From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nautilus: Add NixOS module and pass extensions thru wrapper
Date: Thu, 13 Jun 2024 11:30:23 +0000
Message-ID: <319535.rc1638051752@nixpkgs.nixlore.dev>
In-Reply-To: <319535.patch.b896cba908d4@nixpkgs.nixlore.dev>
References: <319535@nixpkgs.nixlore.dev> <319535.patch.b896cba908d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319535#discussion_r1638051752
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nautilus/wrapper.nix b/pkgs/by-name/na/nautilus/wrapper.nix
> @@ -0,0 +1,38 @@
> [...]
> +  '';
> +
> +  meta = nautilus.meta // {
> +    description =
> +      nautilus.meta.description
> +      +
> +        lib.optionalString (nautilusExtensions != [])
> +          " (with extensions: ${lib.concatStringsSep ", " (map (x: x.name) nautilusExtensions)})";

Maybe use `x.pname`?
