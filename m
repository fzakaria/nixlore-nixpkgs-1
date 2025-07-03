From: "opl-" <opl-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Font anti-aliasing in Java programs
Date: Thu, 03 Jul 2025 10:33:17 +0000
Message-ID: <422043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422043
X-GitHub-Login: opl-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(tl;dr at the end)

Java's support for rendering anti-aliased fonts is a mess. The drawn text is frequently ugly and difficult to read after Java decides to default to rendering aliased text, especially on KDE. This lead to a lot of packages setting the Java property `awt.useSystemAAFontSettings` in the wrapper.

Having gotten annoyed enough to spend a few hours looking into this again, I found multiple common problems I wish to document. I also have some open questions at the end, as I think in the long run we should try to finally make this work on a system configuration level.

I'm using JDK 26+4 as reference.


# Currently common problems

## Setting `_JAVA_OPTIONS` with `--prefix` and an invalid separator

Some packages use `makeWrapper [...] --prefix _JAVA_OPTIONS : "-Dawt.useSystemAAFontSettings=gasp"`.

The correct separator is `" "` (a space): `makeWrapper [...] --prefix _JAVA_OPTIONS " " "-Dawt.useSystemAAFontSettings=gasp"`

This is because if the user already has `_JAVA_OPTIONS` set on their system, using a colon causes Java to receive an incorrect argument:

```
Picked up _JAVA_OPTIONS: -Dawt.useSystemAAFontSettings=gasp:-Dawt.useSystemAAFontSettings=lcd
```

Which gets parsed as the property `awt.useSystemAAFontSettings` having a value of `gasp:-Dawt.useSystemAAFontSettings=lcd` (which can be easily verified using VisualVM).


## Setting `_JAVA_OPTIONS` with `--set`

Some packages use `makeWrapper [...] --set _JAVA_OPTIONS "-Dawt.useSystemAAFontSettings=gasp"`

The more correct option to use is `--prefix`, as above.

This overrides the user's existing options, preventing them from using an anti-aliasing setting more suitable for their screens (more on this below), and preventing any other uses of this environment variable.


## Setting `awt.useSystemAAFontSettings` to values other than `gasp`

Java has multiple font anti-aliasing strategies. Setting `awt.useSystemAAFontSettings` allows forcing it to use a specific one, regardless of the actual system settings.

Arguably `gasp` is the smartest safe setting; `on` will try to force anti-aliasing where it doesn't belong, while any of the `lcd` variants will look incorrect on screens with different subpixel arrangements.

The actual values are documented elsewhere on the internet ([Java docs](https://docs.oracle.com/javase/8/docs/technotes/guides/2d/flags.html#aaFonts), [Arch wiki](https://wiki.archlinux.org/title/Java_Runtime_Environment_fonts#Overriding_the_automatically_picked_up_settings)), but those are all a little too vague for my tastes, so I looked into this myself ([source](https://github.com/openjdk/jdk/blob/1ca008fd02496dc33e2707c102560cae1690fba5/src/java.desktop/share/classes/sun/awt/SunToolkit.java#L1662-L1689)):

Value | Meaning | Docs
---|---|---
Unset or `true` | Java tries to [find](https://github.com/openjdk/jdk/blob/1ca008fd02496dc33e2707c102560cae1690fba5/src/java.desktop/share/classes/sun/awt/SunToolkit.java#L1743) [existing](https://github.com/openjdk/jdk/blob/1ca008fd02496dc33e2707c102560cae1690fba5/src/java.desktop/unix/classes/sun/awt/UNIXToolkit.java#L395-L443) [system](https://github.com/openjdk/jdk/blob/74822ce12acaf9816aa49b75ab5817ced3710776/src/java.desktop/unix/classes/sun/awt/X11/XToolkit.java#L1591-L1631) [settings](https://github.com/openjdk/jdk/blob/74822ce12acaf9816aa49b75ab5817ced3710776/src/java.desktop/unix/native/common/awt/fontpath.c#L733-L758), unless its [disabled](https://github.com/openjdk/jdk/blob/1ca008fd02496dc33e2707c102560cae1690fba5/src/java.desktop/share/classes/sun/awt/SunToolkit.java#L1740) in some [odd conditions](https://github.com/openjdk/jdk/blob/74822ce12acaf9816aa49b75ab5817ced3710776/src/java.desktop/share/classes/sun/awt/SunToolkit.java#L1620-L1643) | spaghetti
Set to anything not listed below (like `false`) | Text anti-aliasing hints never get set, using a value for default which [depends on the graphics AA](https://github.com/openjdk/jdk/blob/74822ce12acaf9816aa49b75ab5817ced3710776/src/java.desktop/share/classes/sun/java2d/SunGraphics2D.java#L707-L712) | [Docs](https://github.com/openjdk/jdk/blob/74822ce12acaf9816aa49b75ab5817ced3710776/src/java.desktop/share/classes/java/awt/RenderingHints.java#L375-L381)
`on` | Anti-aliasing is always on, using grey-scale pixels | [Docs](https://github.com/openjdk/jdk/blob/74822ce12acaf9816aa49b75ab5817ced3710776/src/java.desktop/share/classes/java/awt/RenderingHints.java#L367-L373) [Implementation](https://github.com/openjdk/jdk/blob/74822ce12acaf9816aa49b75ab5817ced3710776/src/java.desktop/share/classes/sun/java2d/loops/DrawGlyphListAA.java#L124-L127)
`gasp` | Anti-aliasing is on, using grey-scale pixels, unless the font says it shouldn't be at a given size | [Docs](https://github.com/openjdk/jdk/blob/74822ce12acaf9816aa49b75ab5817ced3710776/src/java.desktop/share/classes/java/awt/RenderingHints.java#L392-L417) [Implementation 1](https://github.com/openjdk/jdk/blob/74822ce12acaf9816aa49b75ab5817ced3710776/src/java.desktop/share/classes/sun/font/FontStrikeDesc.java#L106-L143) [Implementation 2](https://github.com/openjdk/jdk/blob/74822ce12acaf9816aa49b75ab5817ced3710776/src/java.desktop/share/classes/sun/java2d/SunGraphics2D.java#L720-L7259)
`lcd` or `lcd_hrgb` | Anti-aliasing is on, using horizontal RGB sub-pixels | [Docs](https://github.com/openjdk/jdk/blob/74822ce12acaf9816aa49b75ab5817ced3710776/src/java.desktop/share/classes/java/awt/RenderingHints.java#L419-L464)
`lcd_hbgr` | Anti-aliasing is on, using horizontal BGR sub-pixels | [Docs](https://github.com/openjdk/jdk/blob/74822ce12acaf9816aa49b75ab5817ced3710776/src/java.desktop/share/classes/java/awt/RenderingHints.java#L466-L481)
`lcd_vrgb` | Anti-aliasing is on, using vertical RGB sub-pixels | [Docs](https://github.com/openjdk/jdk/blob/74822ce12acaf9816aa49b75ab5817ced3710776/src/java.desktop/share/classes/java/awt/RenderingHints.java#L483-L499)
`lcd_vbgr` | Anti-aliasing is on, using vertical BGR sub-pixels | [Docs](https://github.com/openjdk/jdk/blob/74822ce12acaf9816aa49b75ab5817ced3710776/src/java.desktop/share/classes/java/awt/RenderingHints.java#L501-L517)


# Bigger picture problems

... But should we be using `_JAVA_OPTIONS`? Or even `awt.useSystemAAFontSettings` at all?


## `_JAVA_OPTIONS` is undocumented and unsupported

> We currently prepend a _JAVA_OPTIONS environment variable but this is not documented or supported.

> Platforms which support environment variables or other named strings, may support the JAVA_TOOL_OPTIONS variable.

(from https://bugs.openjdk.org/browse/JDK-4971166)

Not only is it unsupported, but it has a supported replacement: `JAVA_TOOL_OPTIONS`. Well, more of a recommendation. A platform "may support" it.

Providing both `JAVA_TOOL_OPTIONS` and `_JAVA_OPTIONS` applies them in that order (VisualVM confirms `gasp` is the actual property value):

```
Picked up JAVA_TOOL_OPTIONS: -Dawt.useSystemAAFontSettings=on
Picked up _JAVA_OPTIONS: -Dawt.useSystemAAFontSettings=gasp
```


## `makeWrapper` provides `--add-flags`

We can also do away with the environment variables and use `--add-flags "-Dawt.useSystemAAFontSettings=gasp"`.

When used together with the environment variables, the order is `JAVA_TOOL_OPTIONS` -> CLI arguments -> `_JAVA_OPTIONS` (again, checked with VisualVM).

The drawback might be that in most cases a child process will not receive the same set of arguments.


## Java can read system settings

All of the above are kind of just hiding the real problem: we shouldn't need to package every Java program with text rendering in mind! Java already tries to read system settings.

In the long term it'd be good to figure out where this whole dance goes wrong. That's for later though, I already spent too much time writing this.


## `-Dswing.aatext=true -Dsun.desktop=gnome`

`irpf` and `netbeans` set `swing.aatext`. Is this even necessary? It doesn't even appear to exist in the openjdk repository.

The nix jdk8 and jdk11 packages remove a check for property `sun.desktop` being `"gnome"`. Why?


# TL;DR

Today, I'm opening a PR to fix how we construct `_JAVA_OPTIONS`, and to switch from using `on`, or worse `led`, to `gasp` as the standard hint, letting users override it with a value suitable for their setup.

What should we do in the future? It's probably a good idea to stop using `_JAVA_OPTIONS` in favor of defining the property directly as an argument to the `java` command, but I'd prefer to wait on input from others before moving forward on this. This also has higher chances of breakage (incorrect argument order, wrappers around launcher programs).

Does anyone have experience with the existing Java mechanisms to define the text AA hints? The two existing paths are Xlib (always tried by Java, maybe could use `xsettingsd`?) and `libfontconfig.so` (only tried when running KDE). Does `swing.aatext` change the outcome?

---

@chayleaf @FliegendeWurst @Infinidoge @tomodachi94 (java team), @edwtjo (openjdk)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/422043
