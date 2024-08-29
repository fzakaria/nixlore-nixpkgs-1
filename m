From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] treewide/nixos: remove `with lib;` part 4
Date: Thu, 29 Aug 2024 23:10:51 +0000
Message-ID: <335631.rc1737450174@nixpkgs.nixlore.dev>
In-Reply-To: <335631.rc1735330530@nixpkgs.nixlore.dev>
References: <335631@nixpkgs.nixlore.dev> <335631.rc1735330530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335631#discussion_r1737450174
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/jitsi-videobridge.nix b/nixos/modules/services/networking/jitsi-videobridge.nix
> @@ -1,16 +1,13 @@
> [...]
> +  attrsToArgs = a: lib.concatStringsSep " " (lib.mapAttrsToList (k: v: "${k}=${toString v}") a);
>  
>    format = pkgs.formats.hocon { };
>  
>    # We're passing passwords in environment variables that have names generated
>    # from an attribute name, which may not be a valid bash identifier.
> -  toVarName = s: "XMPP_PASSWORD_" + stringAsChars (c: if builtins.match "[A-Za-z0-9]" c != null then c else "_") s;
> +  toVarName = s: "XMPP_PASSWORD_" + lib.stringAsChars (c: if builtins.match "[A-Za-z0-9]" c != null then c else "_") s;

see: https://github.com/NixOS/nixpkgs/blob/master/lib/strings.nix#L893
