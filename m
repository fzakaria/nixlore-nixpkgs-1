From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/network-interfaces: remove network-interfaces.target
Date: Sat, 30 Dec 2023 17:44:20 +0000
Message-ID: <272169.rc1438667047@nixpkgs.nixlore.dev>
In-Reply-To: <272169.patch.c0ef1f947903@nixpkgs.nixlore.dev>
References: <272169@nixpkgs.nixlore.dev> <272169.patch.c0ef1f947903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272169#discussion_r1438667047
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -451,6 +451,21 @@ in
> [...]
> +    assertions = concatLists (
> +      mapAttrsToList
> +        (name: service:
> +          map (message: {
> +            assertion = false;
> +            inherit message;
> +          }) (concatLists [
> +            (optional ((builtins.elem "network-interfaces.target" service.after) || (builtins.elem "network-interfaces.target" service.wants))

I think this is a fine set of things to check. It could be mentioned in a bunch of other places, such as conflicts or before, and likely others.

Frankly this assertion, though requested, feels like gold-plating. If it helps this review go through, fine.
