From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zeekstd: init at 0.2.2
Date: Sun, 16 Mar 2025 17:20:23 +0000
Message-ID: <387636.rc1997665881@nixpkgs.nixlore.dev>
In-Reply-To: <387636.patch.119b75c310b4@nixpkgs.nixlore.dev>
References: <387636@nixpkgs.nixlore.dev> <387636.patch.119b75c310b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387636#discussion_r1997665881
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/image/repart-image.nix b/nixos/modules/image/repart-image.nix
> @@ -89,11 +90,13 @@ let
>    compressionPkg = {
>      "zstd" = zstd;
>      "xz" = xz;
> +    "zstd-seekable" = zeekstd;

As seekable zstd archives are backwards compatible, we should think about just generating them by default in the future instead of a separate option. However, for now, it's the sensible thing to have a separate option.
