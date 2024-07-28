From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Collabora Online
Date: Sun, 28 Jul 2024 22:07:13 +0000
Message-ID: <330708.rc1694345660@nixpkgs.nixlore.dev>
In-Reply-To: <330708.patch.afb0b0ee5821@nixpkgs.nixlore.dev>
References: <330708@nixpkgs.nixlore.dev> <330708.patch.afb0b0ee5821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330708#discussion_r1694345660
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/collabora-online.nix b/nixos/modules/services/web-apps/collabora-online.nix
> @@ -0,0 +1,1638 @@
> [...]
> +          toString x
> +        else if lib.isString x then
> +          lib.escapeXML x
> +        else
> +          throw "Unsupported type: ${builtins.toJSON x}";
> +    in
> +    # Example config file is taken from https://github.com/CollaboraOnline/online/blob/master/coolwsd.xml.in
> +    pkgs.writeText "coolwsd.xml" ''

How about we take the vendored file, import it from the package and then use an xml manipulation tool to substitute the values in?
