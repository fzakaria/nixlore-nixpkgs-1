From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] open{jdk{8,11,17,21,23},jfx{17,21,23}}: deduplicate
Date: Sat, 09 Nov 2024 00:34:08 +0000
Message-ID: <350736.c2465941479@nixpkgs.nixlore.dev>
In-Reply-To: <350736@nixpkgs.nixlore.dev>
References: <350736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350736#issuecomment-2465941479
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`refs/tags/jdk-23.0.1+11` is a correct version to update to, what’s the problem? We deliberately pick the tags corresponding to GA releases but without the `-ga` suffix so that we have the build number information available. That will allow us to give proper full `java -evrsion` output matching other Java builds like Temurin and Zulu, which identify their builds with the full version including build number and pass that build number information down to the OpenJDK build process.

The problem with the Java dependency is that having to build an OpenJDK version to update that same OpenJDK version causes problems when adding new versions and causes huge builds when doing it on top of `staging`. (It also made it basically impossible for me to run on macOS, where our OpenJDK packaging still needs work.) The logic needed changing to include the build number and to handle OpenJFX repositories and I was more comfortable doing it in Python than Java, and @Infinidoge, the other maintainer who has been working on cleaning up our OpenJDK packaging, agreed that it was preferable to have it in that language. Nixpkgs maintainers that aren’t familiar with a given language ecosystem will sometimes have to use and modify these scripts, and Python is the most common language after Bash for tooling tasks like these in the tree. Since the version format is documented as a simple regular expression by OpenJDK, and the modifications to handle the OpenJFX repositories meant that it needed modifying anyway, I don’t think the duplication is a problem. I am not even sure `java.lang.Runtime.Version` handles the JDK 8 version format, though I admittedly did not check.
