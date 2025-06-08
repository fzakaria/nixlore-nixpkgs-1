From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kandim: Fix pkg name withSecretProvisioning
Date: Sun, 08 Jun 2025 17:36:26 +0000
Message-ID: <405263.rc2134781505@nixpkgs.nixlore.dev>
In-Reply-To: <405263.patch.89187a62b440@nixpkgs.nixlore.dev>
References: <405263@nixpkgs.nixlore.dev> <405263.patch.89187a62b440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405263#discussion_r2134781505
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
> @@ -767,7 +767,7 @@ in
>              -> cfg.package.enableSecretProvisioning;
>            message = ''
>              Specifying an admin account password or oauth2 basicSecretFile requires kanidm to be built with the secret provisioning patches.
> -            You may want to set `services.kanidm.package = pkgs.kanidmWithSecretProvisioning;`.
> +            You may want to set `services.kanidm.package = pkgs.kanidm.withSecretProvisioning;`.

Actually, both are correct ...
https://github.com/NixOS/nixpkgs/blob/b22909a5fe8490fa06451718cf3224eea506dac8/pkgs/top-level/all-packages.nix#L10471
