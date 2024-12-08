From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k9s: Fix check on darwin with CGO_ENABLED=0
Date: Sun, 08 Dec 2024 03:38:19 +0000
Message-ID: <363041.rc1874605298@nixpkgs.nixlore.dev>
In-Reply-To: <363041.patch.9ab680edd729@nixpkgs.nixlore.dev>
References: <363041@nixpkgs.nixlore.dev> <363041.patch.9ab680edd729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363041#discussion_r1874605298
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/k9/k9s/package.nix b/pkgs/by-name/k9/k9s/package.nix
> @@ -19,14 +19,14 @@ buildGoModule rec {
> [...]
> +  tags = [ "netgo" ];
>  
>    proxyVendor = true;
>  
>    vendorHash = "sha256-ENn2BpGFEpiTNZbnNVt4hv4R6NTT3GivFd3rTy3xEH8=";
>  
> -  # TODO investigate why some config tests are failing
> -  doCheck = !(stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64);

Disabled in https://github.com/NixOS/nixpkgs/pull/164667
