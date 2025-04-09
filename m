From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openjdk24: init at 24+36
Date: Wed, 09 Apr 2025 19:03:14 +0000
Message-ID: <397129.c2790709767@nixpkgs.nixlore.dev>
In-Reply-To: <397129@nixpkgs.nixlore.dev>
References: <397129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397129#issuecomment-2790709767
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am now, however, bumping into a whole new problem:
> /build/source/build/linux-x86_64-server-release/buildtools/manpages/pandoc-troff-manpage-filter: createProcess: posix_spawnp: does not exist (No such file or directory)

`ENABLE_PANDOC` is true now in the [makefile jungle](https://github.com/openjdk/jdk24u/blob/jdk-24%2B36/make/CompileToolsJdk.gmk#L124), so some filter gets setup (which lives [here](https://github.com/openjdk/jdk24u/tree/jdk-24%2B36/make/jdk/src/classes/build/tools/pandocfilter)) and then it gets used [here](https://github.com/openjdk/jdk24u/blob/jdk-24+36/make/common/modules/LauncherCommon.gmk#L200) I think.

They mention it is written in Java*Script*, but actually it has been [rewritten in plain Java 5 years ago](https://github.com/openjdk/jdk24u/tree/jdk-24%2B36/make/jdk/src/classes/build/tools/pandocfilter), so I get the feeling this might just be an oversight after all and not much we could do about.

The actual filter code isn't even [30 lines](https://github.com/openjdk/jdk24u/blob/jdk-24%2B36/make/jdk/src/classes/build/tools/pandocfilter/PandocManPageTroffFilter.java) and it seems to only concern some aesthetic changes to the documentation, so I wouldn't be against patching it out for now...

I'll try to run a build outside of nix to try to find the culprit though. (kind-of annoying how nix doesn't let you look at /build after a failure)
