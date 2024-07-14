From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwlb: init at 0-unstable-2024-05-17
Date: Sun, 14 Jul 2024 13:20:11 +0000
Message-ID: <325656.rc1677134413@nixpkgs.nixlore.dev>
In-Reply-To: <325656.patch.69df11a3d138@nixpkgs.nixlore.dev>
References: <325656@nixpkgs.nixlore.dev> <325656.patch.69df11a3d138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325656#discussion_r1677134413
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dw/dwlb/package.nix b/pkgs/by-name/dw/dwlb/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  # Allow alternative config.def.h usage. Taken from dwl.nix.
> +  postPatch = let
> +    configFile = if lib.isDerivation conf || builtins.isPath conf
> +                 then conf
> +                 else writeText "config.def.h" conf;
> +  in lib.optionalString (conf != null) "cp ${configFile} config.def.h";
> +
> +  installPhase = "make PREFIX=$out install";

```suggestion
  installFlags = [ "PREFIX=$(out)" ];
```
