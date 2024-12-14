From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_sile:_0.15.7_=E2=86=92_0.15.8?=
Date: Sat, 14 Dec 2024 20:47:22 +0000
Message-ID: <364873.c2543340434@nixpkgs.nixlore.dev>
In-Reply-To: <364873@nixpkgs.nixlore.dev>
References: <364873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364873#issuecomment-2543340434
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Still there's an error on Darwin:

Ya she's broke.

I've been debugging this CI runs half the day and still haven't nailed it down. I do know I can build it just fine from source myself on macOS with Homebrew supplied dependencies, but building the Homebrew formula is throwing this same error. I think the difference is it builds from Git using autotools from scratch, but not from the release source tarball. Inspecting the config status after `./configure` shows it set the right vars for `*.dylib` support, but somehow it's using generated code from the system that built the source tarball instead of the configure-time discovered values.

I'm still working on it. We can either put this on hold or mark it as still broken on Darwin.
