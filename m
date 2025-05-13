From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.jdk: 21.0.4 -> 21.0.6, jetbrains.jcef: 867 -> 1014
Date: Tue, 13 May 2025 11:29:36 +0000
Message-ID: <406654.c2876127400@nixpkgs.nixlore.dev>
In-Reply-To: <406654@nixpkgs.nixlore.dev>
References: <406654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406654#issuecomment-2876127400
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

animeko (cc @emaryn) fails to build with this new jetbrains-jdk version. It's not entirely clear to my why animeko even uses the Jetbrains JDK? Unfortunately all the upstream documentation seems to be in Japanese.
I'm not really a Java developer, but its `gradle.properties` requires the JDK like this:
```
jvm.toolchain.vendor=jetbrains
jvm.toolchain.version=17
```
So I guess it needs version 17 specifically? I see that we have version 17 [in tree as well](https://github.com/NixOS/nixpkgs/blob/1920962911d804573d02e8b39ed212ef3a2e8eac/pkgs/development/compilers/jetbrains-jdk/17.nix), so my guess would be that we just have to switch animeko to use jetbrains-jdk17?
