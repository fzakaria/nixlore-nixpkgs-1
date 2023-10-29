From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Dex support remote postgresql
Date: Sun, 29 Oct 2023 00:54:51 +0000
Message-ID: <263900.rc1375340954@nixpkgs.nixlore.dev>
In-Reply-To: <263900.rc1375322950@nixpkgs.nixlore.dev>
References: <263900@nixpkgs.nixlore.dev> <263900.rc1375322950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263900#discussion_r1375340954
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dex.nix b/nixos/modules/services/web-apps/dex.nix
> @@ -31,9 +40,17 @@ in
> [...]
>  
> +    mount_postgresql = mkOption {
> +      type = types.bool;
> +      default = false;
> +      description = lib.mdDoc ''
> +        Should we automatically mount /var/run/postgresql for a local postgresql server?
> +      '';
> +    };

Yes, we can ignore the error in `BindPaths`, but I don't think we can ignore the error in `after`.
