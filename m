From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin.dtrace: init at 411
Date: Tue, 25 Mar 2025 02:03:21 +0000
Message-ID: <392918.c2749853468@nixpkgs.nixlore.dev>
In-Reply-To: <392918@nixpkgs.nixlore.dev>
References: <392918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392918#issuecomment-2749853468
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe once we replace xcbuild with Swift Build we can consider using the upstream Xcode projects, but patching and dealing with them will still really suck (since they don’t usually build outside of Apple).

Yeah the dtrace was depending on a giant pile of internal only headers and private frameworks, most of them unnecessary. My effort to rewrite the build system was certainly lower than figuring out how the heck xcode works. It's... baroque.

As to the meson stuff: I found it *extremely* confusing to see files from the directory used without appearing as nix language path literals. The way that it fetches all the meson files in the hierarchy and then drills down to just the package is cute but it was a violation of my standard assumptions with respect to nix code: no file is used unless it appears as a path literal. And it seems like it's just done to avoid one line of code in each derivation, which feels like a poor trade for assumption violations.

> While the Lix team is set as the maintainers, I assume this will get bumped when the other source releases are bumped? For example, the 15.3 source releases were uploaded a few weeks ago. We’ll be updating those soon. If they included a dtrace update (which they don’t), should dtrace also be updated?

Fine with me, I listed us there not to block things but to be notified of changes or breakages since we will be using it.
