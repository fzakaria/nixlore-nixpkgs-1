From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.rtl8852au: fix build
Date: Sun, 25 May 2025 06:51:59 +0000
Message-ID: <410672.rc2106104298@nixpkgs.nixlore.dev>
In-Reply-To: <410672.rc2106095993@nixpkgs.nixlore.dev>
References: <410672@nixpkgs.nixlore.dev> <410672.rc2106095993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410672#discussion_r2106104298
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rtl8852au/default.nix b/pkgs/os-specific/linux/rtl8852au/default.nix
> @@ -27,6 +28,14 @@ stdenv.mkDerivation (finalAttrs: {
>      "format"
>    ];
>  
> +  patches = [
> +    # fix builds for kernels >= 6.13 and 6.14
> +    (fetchpatch2 {
> +      url = "https://patch-diff.githubusercontent.com/raw/lwfinger/rtl8852au/pull/115.patch";

Will do, thanks
