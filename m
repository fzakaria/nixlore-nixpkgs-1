From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/deprecated: alias mapAttrsFlatten to mapAttrsToList
Date: Fri, 19 Jul 2024 21:16:13 +0000
Message-ID: <328381.rc1684982465@nixpkgs.nixlore.dev>
In-Reply-To: <328381.patch.7919709a2352@nixpkgs.nixlore.dev>
References: <328381@nixpkgs.nixlore.dev> <328381.patch.7919709a2352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328381#discussion_r1684982465
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/openvpn.nix b/nixos/modules/services/networking/openvpn.nix
> @@ -223,7 +223,7 @@ in
>  
>    config = mkIf (cfg.servers != { }) {
>  
> -    systemd.services = (listToAttrs (mapAttrsFlatten (name: value: nameValuePair "openvpn-${name}" (makeOpenVPNJob value name)) cfg.servers))
> +    systemd.services = (listToAttrs (mapAttrsToList (name: value: nameValuePair "openvpn-${name}" (makeOpenVPNJob value name)) cfg.servers))

Pulled in because of a top-level `with` statement 😿
