From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-infra jitsi prep
Date: Sun, 14 Apr 2024 19:28:23 +0000
Message-ID: <297809.rc1564887776@nixpkgs.nixlore.dev>
In-Reply-To: <297809.patch.1276322ea92f@nixpkgs.nixlore.dev>
References: <297809@nixpkgs.nixlore.dev> <297809.patch.1276322ea92f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297809#discussion_r1564887776
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
> @@ -336,10 +336,10 @@ let
>          '';
>        };
>  
> -      vcard_muc = mkOption {
> -        type = types.bool;
> -        default = true;
> -      description = lib.mdDoc "Adds the ability to set vCard for Multi User Chat rooms";
> +      extraModules = mkOption {

Lists tend to be annoying because they make it very difficult to remove items from the default value. Can this be an attrset instead with e.g. `"muc_mam".enable = true;`?

(I actually don't know if we have something better as a common pattern for this in NixOS - I just know lists are annoying and that's how I would intuitively have go at fixing this.)
