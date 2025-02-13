From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sonarr: add settings option
Date: Thu, 13 Feb 2025 20:57:52 +0000
Message-ID: <373576.rc1955203472@nixpkgs.nixlore.dev>
In-Reply-To: <373576.rc1951767819@nixpkgs.nixlore.dev>
References: <373576@nixpkgs.nixlore.dev> <373576.rc1951767819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373576#discussion_r1955203472
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sonarr.nix b/nixos/modules/services/misc/sonarr.nix
> @@ -27,6 +39,64 @@ in
> [...]
> +        type = lib.types.submodule {
> +          freeformType = (pkgs.formats.ini { }).type;
> +          options = {
> +            update = {
> +              mechanism = lib.mkOption {
> +                type = with lib.types; nullOr str;
> +                description = "which update mechanism to use";
> +                default = "external";

exactly. if you set it to `null` then it would show you an "update" button. but with `"external"` it stops checking.
