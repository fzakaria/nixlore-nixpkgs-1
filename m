From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-infra jitsi prep
Date: Sun, 14 Apr 2024 19:31:05 +0000
Message-ID: <297809.rc1564888584@nixpkgs.nixlore.dev>
In-Reply-To: <297809.patch.1276322ea92f@nixpkgs.nixlore.dev>
References: <297809@nixpkgs.nixlore.dev> <297809.patch.1276322ea92f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297809#discussion_r1564888584
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
> @@ -336,10 +336,10 @@ let
> [...]
> -      vcard_muc = mkOption {
> -        type = types.bool;
> -        default = true;
> -      description = lib.mdDoc "Adds the ability to set vCard for Multi User Chat rooms";
> +      extraModules = mkOption {
> +        type = types.listOf types.str;
> +        default = [ "muc_mam" "vcard_muc" ];
> +        description = "Add more modules to the muc Component";

Capitalize `MUC` to match the documentation in other settings. Also remove the unnecessary capitalization from `Component`.
