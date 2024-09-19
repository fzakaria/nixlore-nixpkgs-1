From: "Raroh73" <Raroh73@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xone: fix kernel 6.11 compatibility
Date: Thu, 19 Sep 2024 20:50:33 +0000
Message-ID: <342528.rc1767574833@nixpkgs.nixlore.dev>
In-Reply-To: <342528.rc1767504627@nixpkgs.nixlore.dev>
References: <342528@nixpkgs.nixlore.dev> <342528.rc1767504627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342528#discussion_r1767574833
X-GitHub-Login: Raroh73
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/xone/default.nix b/pkgs/os-specific/linux/xone/default.nix
> @@ -11,6 +11,15 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-srAEw1ai5KT0rmVUL3Dut9R2mNb00AAZVCcINikh2sM=";
>    };
>  
> +  patches = [
> +    # Fix build on kernel 6.11
> +    (fetchpatch {
> +      name = "kernel-6.11.patch";
> +      url = "https://patch-diff.githubusercontent.com/raw/medusalix/xone/pull/48.patch";

Fixed.
