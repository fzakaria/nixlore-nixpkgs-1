From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] librespeed-{go,rust},nixos/librespeed: init
Date: Wed, 02 Oct 2024 20:59:18 +0000
Message-ID: <345505.rc1785244021@nixpkgs.nixlore.dev>
In-Reply-To: <345505.patch.6af67500fe5d@nixpkgs.nixlore.dev>
References: <345505@nixpkgs.nixlore.dev> <345505.patch.6af67500fe5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345505#discussion_r1785244021
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/librespeed.nix b/nixos/modules/services/web-apps/librespeed.nix
> @@ -0,0 +1,408 @@
> [...]
> +              UMask = "u=rw";
> +            };
> +          };
> +          librespeed = {
> +            description = "LibreSpeed server daemon";
> +            wantedBy = [ "multi-user.target" ];
> +            wants = [ "network-online.target" ];
> +            requires = lib.optionals (cfg.secrets != { }) [ "librespeed-secrets.service" ];

```suggestion
          librespeed = {
            description = "LibreSpeed server daemon";
            wantedBy = [ "multi-user.target" ];
            wants = [
              "network.target"
            ] ++ lib.optionals (cfg.useACMEHost != null) [
              "acme-finished-${cfg.useACMEHost}.target"
            ];
            requires = lib.optionals (cfg.secrets != { }) [ "librespeed-secrets.service" ];
            after = [
              "network.target"
            ] ++ lib.optionals (cfg.secrets != { }) [
              "librespeed-secrets.service"
            ] ++ lib.optionals (cfg.useACMEHost != null) [
              "acme-finished-${cfg.useACMEHost}.target"
            ];
```
