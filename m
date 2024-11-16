From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: Refactor setup process
Date: Sat, 16 Nov 2024 20:21:23 +0000
Message-ID: <355087.rc1845233166@nixpkgs.nixlore.dev>
In-Reply-To: <355087.rc1845169317@nixpkgs.nixlore.dev>
References: <355087@nixpkgs.nixlore.dev> <355087.rc1845169317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355087#discussion_r1845233166
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
> @@ -285,10 +279,10 @@ let
> [...]
>        description = "Generate self-signed certificate for ${cert}";
> -      after = [ "acme-selfsigned-ca.service" "acme-fixperms.service" ] ++ lib.optional (cfg.maxConcurrentRenewals > 0) "acme-lockfiles.service";
> -      requires = [ "acme-selfsigned-ca.service" "acme-fixperms.service" ] ++ lib.optional (cfg.maxConcurrentRenewals > 0) "acme-lockfiles.service";
> +      after = [ "acme-setup.service" ];
> +      requires = [ "acme-setup.service" ];
>  
> -      path = with pkgs; [ minica ];
> +      path = [ pkgs.minica ];

It's used in two places, as you noted. I feel that declaring path entries is more semantically logical than using lib functions to achieve the same result.
