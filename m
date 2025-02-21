From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sonarr: add settings option
Date: Fri, 21 Feb 2025 13:30:58 +0000
Message-ID: <373576.rc1965480055@nixpkgs.nixlore.dev>
In-Reply-To: <373576.patch.3e40ff7bbe0b@nixpkgs.nixlore.dev>
References: <373576@nixpkgs.nixlore.dev> <373576.patch.3e40ff7bbe0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373576#discussion_r1965480055
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sonarr.nix b/nixos/modules/services/misc/sonarr.nix
> @@ -27,6 +39,79 @@ in
> [...]
> +        type = lib.types.submodule {
> +          freeformType = (pkgs.formats.ini { }).type;
> +          options = {
> +            update = {
> +              mechanism = lib.mkOption {
> +                type = with lib.types; nullOr str;
> +                description = "which update mechanism to use";
> +                default = "external";

Was making the update.mechanism type an enum considered?
