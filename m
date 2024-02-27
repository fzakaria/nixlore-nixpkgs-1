From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] corretto: fix Darwin build
Date: Tue, 27 Feb 2024 08:15:02 +0000
Message-ID: <290808.c1966002625@nixpkgs.nixlore.dev>
In-Reply-To: <290808@nixpkgs.nixlore.dev>
References: <290808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290808#issuecomment-1966002625
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR was motivated by issue #290341 ("Corretto build fails on macos"). Corretto was originally added (by me) in PR #263736 ( follow-up was #272226, [Corretto is Amazon's Java distribution](https://aws.amazon.com/corretto/)). It seems that that the original PR never went through ofBorg's testing of the compilation on Darwin (at least I can't see anything in the PR Conversation). 

Currently, Corretto can't build on Darwin. I do not have access to a Mac so I can't work in this.
I suspect the `buildPhase` might be okay (now) but `installPhase` not.
In this (draft) PR, I purely speculated how things could work based on the feedback from @atl-nick in #290341.
@wegank [pointed out](https://github.com/NixOS/nixpkgs/pull/290808#issuecomment-1962759871), that the current approach might not work at all since Darwin's JDK is `zulu` by default, not `openjdk`.

For reference, [here](https://github.com/corretto/corretto-11/blob/develop/installers/mac/tar/build.gradle#L158) is the gradle task that I think would build the tar.gz'ed jdk on Darwin.

@NixOS/darwin-maintainers Do you mind having a look into this?
