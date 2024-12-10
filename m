From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Fix cross eval issues
Date: Tue, 10 Dec 2024 14:43:28 +0000
Message-ID: <362546.rc1878228185@nixpkgs.nixlore.dev>
In-Reply-To: <362546.rc1876521444@nixpkgs.nixlore.dev>
References: <362546@nixpkgs.nixlore.dev> <362546.rc1876521444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362546#discussion_r1878228185
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/stdenv/gcc-stageCompare.nix b/pkgs/test/stdenv/gcc-stageCompare.nix
> @@ -14,6 +14,8 @@
>  }:
>  
>  assert stdenv.cc.isGNU;
> +assert lib.assertMsg (pkgs.gcc-unwrapped ? checksum) "No `checksum` output in `gcc-unwrapped` see conditional in `gcc/common/checksum.nix`";

You mean add a stub `checksum` attr to gcc? I think it's fine the way it is now, we don't stub conditional outputs in other packages.
