From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lix: only use LTO with GCC
Date: Sat, 07 Dec 2024 02:23:49 +0000
Message-ID: <353576.rc1874220882@nixpkgs.nixlore.dev>
In-Reply-To: <353576.rc1827189312@nixpkgs.nixlore.dev>
References: <353576@nixpkgs.nixlore.dev> <353576.rc1827189312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353576#discussion_r1874220882
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/lix/common.nix b/pkgs/tools/package-management/lix/common.nix
> @@ -190,7 +190,7 @@ stdenv.mkDerivation {
>      [
>        # Enable LTO, since it improves eval performance a fair amount
>        # LTO is disabled on static due to strange linking errors
> -      (lib.mesonBool "b_lto" (!stdenv.hostPlatform.isStatic))
> +      (lib.mesonBool "b_lto" (!stdenv.hostPlatform.isStatic && stdenv.cc.isGNU))

> i think it's more important that lix works than that it has LTO in all configurations possible

Agreed.

> I'm inclined to say we should change this to `stdenv.cc.libcxx != null` for now, as that would cover Darwin and the possibly broken (and currently un-evaluatable) libcxx Linux build -- which can always be revisited later

Also agreed.
