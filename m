From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: add no-broken-symlinks hook
Date: Fri, 31 Jan 2025 09:13:35 +0000
Message-ID: <370750.c2626717673@nixpkgs.nixlore.dev>
In-Reply-To: <370750@nixpkgs.nixlore.dev>
References: <370750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370750#issuecomment-2626717673
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libgccjit`: there's no wrapping in this case.  Still, it's not simple and in several minutes I wasn't able to find what exactly is making this symlink.  Reportedly 17k builds depend on this one (transitively; hmm basically just `emacsPackages.*` lol), so for now I simply delete the symlink: c3c1643d8af3
