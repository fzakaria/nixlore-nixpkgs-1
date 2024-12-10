From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Fix cross eval issues
Date: Tue, 10 Dec 2024 21:31:12 +0000
Message-ID: <362546.rc1878882646@nixpkgs.nixlore.dev>
In-Reply-To: <362546.rc1876521444@nixpkgs.nixlore.dev>
References: <362546@nixpkgs.nixlore.dev> <362546.rc1876521444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362546#discussion_r1878882646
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

I meant to check after the `let` on the actual `gcc-stageCompare` thing instead of the `gcc-unwrapped` that we don't actually used (but override).
