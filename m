From: "josephst" <josephst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/recyclarr: add settings configuration option
Date: Sun, 06 Jul 2025 19:41:02 +0000
Message-ID: <393301.rc2188533380@nixpkgs.nixlore.dev>
In-Reply-To: <393301.patch.8123abf3089a@nixpkgs.nixlore.dev>
References: <393301@nixpkgs.nixlore.dev> <393301.patch.8123abf3089a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393301#discussion_r2188533380
X-GitHub-Login: josephst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/recyclarr.nix b/nixos/modules/services/misc/recyclarr.nix
> @@ -59,6 +60,48 @@ in
> [...]
>      };
>  
> +    settings = lib.mkOption {
> +      type = format.type;
> +      default = { };
> +      example = {
> +        enable_ssl_certificate_validation = true;
> +        git_path = "/usr/local/bin/git";

perhaps change to `${pkgs.git}/bin/git` since `/usr/local/bin/git` won't be present on NixOS
