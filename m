From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.bintools: fix copy'n'paste mistake for strip
Date: Tue, 01 Oct 2024 12:12:51 +0000
Message-ID: <345691.c2385615104@nixpkgs.nixlore.dev>
In-Reply-To: <345691@nixpkgs.nixlore.dev>
References: <345691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345691#issuecomment-2385615104
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the original commit, this was actually on purpose.  strip is explicitly mentioned. https://github.com/nixos/nixpkgs/commit/3d1e0393328d3c9128b32fbcb00f88e87af25c7c

I think the reasoning there actually still makes sense — it's best to mirror the behaviour of LLVM_INSTALL_BINUTILS_SYMLINKS, because that's going to be the easiest way to keep it up to date in future, and there's no point forcing a double symlink resolution, so I think we should keep it as it is.
