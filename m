From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/sddm: allow running on wayland without xserver enabled
Date: Sat, 04 May 2024 19:37:32 +0000
Message-ID: <291913.rc1590103635@nixpkgs.nixlore.dev>
In-Reply-To: <291913.rc1589833370@nixpkgs.nixlore.dev>
References: <291913@nixpkgs.nixlore.dev> <291913.rc1589833370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291913#discussion_r1590103635
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/default.nix b/nixos/modules/services/display-managers/default.nix
> @@ -0,0 +1,257 @@
> [...]
> +      defaultSession = lib.mkOption {
> +        type = lib.types.nullOr lib.types.str // {
> +          description = "session name";
> +          check = d:
> +            lib.assertMsg (d != null -> (lib.types.str.check d && lib.elem d config.services.displayManager.sessionData.sessionNames)) ''
> +                Default graphical session, '${d}', not found.
> +                Valid names for 'services.displayManager.defaultSession' are:
> +                  ${lib.concatStringsSep "\n  " cfg.displayManager.sessionData.sessionNames}

#309095
