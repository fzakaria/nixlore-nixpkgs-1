From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_jextract_2023-11-27_(JDK_21)_=E2=86=92_22-j?= =?utf-8?q?extract+3-13_(2024/2/21)?=
Date: Fri, 22 Mar 2024 18:56:47 +0000
Message-ID: <293102.c2015725634@nixpkgs.nixlore.dev>
In-Reply-To: <293102@nixpkgs.nixlore.dev>
References: <293102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293102#issuecomment-2015725634
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can open a PR to update jextract after #295440 gets merged.

Awesome! I'm going to test #295440 on macOS/aarch64 this weekend, so that will help get it merged.

> @SpriteOvO Considering the significant API changes between JDK 21 and 22, and the fact that jextract itself produces very differnt code if you have to use JDK21 (see https://cr.openjdk.org/~mcimadamore/panama/jextract_changes.html) , is there really value in keeping a jextract version compatible with JDK21?

@SpriteOvO wrote:
>> as some downstreams still depend on it and JDK 21 is a LTS version.

JDK 21 is LTS, but Panama (Foreign Functions & Memory API) is a "preview feature" which makes it really hard to build anything real with it (i.e. publish JARs for use by other projects. I even had problems with a Gradle multi-module build). I migrated my project to 22 a few weeks ago and am not looking back (which meant I had to stop using Nix as a source for `jextract` temporarily.)

But, I don't see any harm in renaming the existing `jextract` to `jextract-21` and starting a new one. And we certainly don't want to unnecessarily break anyone's dependencies.

And now that Panama/FF&M is final, I'm hoping it will be possible to use jextract 22 to build headers for JDK 23+. Newer versions of jextract might offer improvements, but headers generated for JDK 22 should work wth JDK 23+ (I don't know what guarantees the JDK makes for that, but this seems a reasonable conclusion given a stable API.)
