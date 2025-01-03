From: "GasInfinity" <GasInfinity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/build-support: cc-wrapper.sh not detecting c++ files by extension
Date: Fri, 03 Jan 2025 18:47:05 +0000
Message-ID: <357527.c2569667899@nixpkgs.nixlore.dev>
In-Reply-To: <357527@nixpkgs.nixlore.dev>
References: <357527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357527#issuecomment-2569667899
X-GitHub-Login: GasInfinity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, never thought that this simple patch would break firefox, weirdly. However, I don't know of any other way to fix the issue that this fix was trying to solve. I think the title is missing some context, the real problem is that some compilers like `clang` expect the standard cpp include paths to be present when compiling cpp source, not that the compiler doesn't change to cpp mode when compiling with cpp files.

As nixpkgs wraps the compiler invocation with a script and that same script adds the cpp standard include paths I thought that just checking for the extension like a lot of compilers do would solve this in a quick way.

I'd be glad to get some help as I'm not very experienced with the nixpkgs codebase and this was the only way I thought of fixing the issue. Maybe someone could give me a pointer to how this could be fixed?

In the meantime, as this is a very niche usecase that only affects some build systems like `xmake` when using clang to build cpp, I'll reopen the issue linked to this PR.

This was a quick and dirty way to fix it. Sorry for the inconvenience.
