From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sabnzbd: module settings, secrets management
Date: Mon, 07 Jul 2025 13:38:38 +0000
Message-ID: <416165.rc2190140767@nixpkgs.nixlore.dev>
In-Reply-To: <416165.patch.e962dc508fd2@nixpkgs.nixlore.dev>
References: <416165@nixpkgs.nixlore.dev> <416165.patch.e962dc508fd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416165#discussion_r2190140767
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sabnzbd/default.nix b/nixos/modules/services/networking/sabnzbd/default.nix
> @@ -0,0 +1,609 @@
> [...]
> +              description = "NotifyOSD settings";
> +              type = types.submodule {
> +                freeformType = (configObjIni { }).type;
> +                options = {
> +                  ntfosd_enable = mkOption {
> +                    type = types.bool;
> +                    description = "Whether to enable NotifyOSD alerts.";
> +                    default = false; # does not make sense in a server environment

This should go into the description.
