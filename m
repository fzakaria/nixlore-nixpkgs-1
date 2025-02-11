From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sonarr: add settings option
Date: Tue, 11 Feb 2025 23:55:57 +0000
Message-ID: <373576.rc1951767819@nixpkgs.nixlore.dev>
In-Reply-To: <373576.patch.3e40ff7bbe0b@nixpkgs.nixlore.dev>
References: <373576@nixpkgs.nixlore.dev> <373576.patch.3e40ff7bbe0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373576#discussion_r1951767819
X-GitHub-Login: ambroisie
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

Should we default to not checking for updates? It's what's usually done in NixOS.
