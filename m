From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: add configureNginx option
Date: Mon, 01 Sep 2025 11:18:20 +0000
Message-ID: <385637.rc2313675042@nixpkgs.nixlore.dev>
In-Reply-To: <385637.rc2313334506@nixpkgs.nixlore.dev>
References: <385637@nixpkgs.nixlore.dev> <385637.rc2313334506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385637#discussion_r2313675042
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -394,6 +425,9 @@ in
>          };
>  
>          services.paperless.settings = lib.mkMerge [
> +          (lib.mkIf (cfg.domain != "") {
> +            PAPERLESS_URL = "https://${cfg.domain}";

Ah, this can be. I tested this on my instance and with the test.
