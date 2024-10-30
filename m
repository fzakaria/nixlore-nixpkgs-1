From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] DocBook schemas: refactor to the unified `docbook` package, add 5.1 and 5.2
Date: Wed, 30 Oct 2024 02:44:51 +0000
Message-ID: <351706.rc1821784054@nixpkgs.nixlore.dev>
In-Reply-To: <351706.rc1821726883@nixpkgs.nixlore.dev>
References: <351706@nixpkgs.nixlore.dev> <351706.rc1821726883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351706#discussion_r1821784054
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26824,23 +26824,40 @@ with pkgs;
> [...]
>  
> -  docbook5 = callPackage ../data/sgml+xml/schemas/docbook-5.0 { };
> +  inherit
> +    (lib.attrsets.mapAttrs'
> +     (relVer: deriv: lib.attrsets.nameValuePair
> +      ("docbook_" + lib.strings.concatStringsSep "_" (lib.strings.splitString "." relVer))
> +      deriv)
> +     (callPackage ../by-name/do/docbook/versions.nix {}))

Because it does not conflict with the by-name RFC. But this is definitely not the intended use of by-name, imo
