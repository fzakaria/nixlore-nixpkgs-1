From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.libunwind: add fake libgcc
Date: Thu, 19 Jun 2025 04:44:11 +0000
Message-ID: <330037.c2986585162@nixpkgs.nixlore.dev>
In-Reply-To: <330037@nixpkgs.nixlore.dev>
References: <330037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330037#issuecomment-2986585162
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this broke the cross-compile target for `pkgsCross.ucrtAarch64`. Windows keeps its shared libraries under `/bin` with `.dll` extensions so this code creates broken symlinks.

I've opened https://github.com/NixOS/nixpkgs/pull/418054 to try and fix that.
