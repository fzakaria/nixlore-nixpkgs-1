From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] apple-sdk: propagate the `libutil` library
Date: Wed, 06 Nov 2024 19:20:52 +0000
Message-ID: <353873.c2460588219@nixpkgs.nixlore.dev>
In-Reply-To: <353873@nixpkgs.nixlore.dev>
References: <353873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353873#issuecomment-2460588219
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MacVim, CPython 3.10, and CPython 3.12 build successfully. Now building the other CPythons and the other packages I’ve touched here. I looked at the source for all of them except MacVim and determined that they expected `<util.h>`, not `<libutil.h>`, as expected for packages supporting Darwin or BSD upstream. I have not tested MacVim as it requires Xcode; cc @lilyball.

There are no packages left referencing `darwin.libutil` except the SDK; maybe it should not really be installing `libutil.h` at all, since apparently nothing wants it on macOS.
