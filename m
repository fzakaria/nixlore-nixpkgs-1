From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kotlin compiler can't find "class roots" when compiling with `gradle` and `jdk23` via `javaToolchains`
Date: Mon, 02 Dec 2024 15:20:11 +0000
Message-ID: <360954.c2511823934@nixpkgs.nixlore.dev>
In-Reply-To: <360954@nixpkgs.nixlore.dev>
References: <360954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360954#issuecomment-2511823934
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lorenzleutgeb Thanks for looking at this!

> The output is structured differently, with `jdk23` using symlinks, and `jrt-fs.jar` is present. No obvious reason why it wouldn't work.

I actually searched for "No class roots are found in the JDK path" in the Kotlin compiler source code and took a quick look at the code.  (I don't understand it fully and I didn't set breakpoints to step through what is actually happening, but) I think the problem is that it is looking for the relative path `lib/jrt-fs.jar` from the root of the JDK contents. In the case of `jdk23` it will not be found, but in the case of `temurin-bin-23` it will be found.

As I mentioned above, overriding the value of `JAVA_TOOLCHAIN_NIX_0` in the Gradle wrapper script and appending "lib/openjdk" causes  the compile to work correctly.


> There's actually a chance that more standardized outputs, e.g. #312887 would help here...

I don't think this will help for this particular problem (though I think better support for finding installed JDKs would be otherwise helpful.) Gradle/Kotlin are successfully finding the right JDK, it's just that `jrt-fs.jar` is not being found within the JDK.
