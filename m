From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Fix cross eval issues
Date: Mon, 09 Dec 2024 18:59:20 +0000
Message-ID: <362546.rc1876521444@nixpkgs.nixlore.dev>
In-Reply-To: <362546.patch.653b3558ee1b@nixpkgs.nixlore.dev>
References: <362546@nixpkgs.nixlore.dev> <362546.patch.653b3558ee1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362546#discussion_r1876521444
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/stdenv/gcc-stageCompare.nix b/pkgs/test/stdenv/gcc-stageCompare.nix
> @@ -14,6 +14,8 @@
>  }:
>  
>  assert stdenv.cc.isGNU;
> +assert lib.assertMsg (pkgs.gcc-unwrapped ? checksum) "No `checksum` output in `gcc-unwrapped` see conditional in `gcc/common/checksum.nix`";

Shouldn't we test this on gcc-stageCompare, though?
