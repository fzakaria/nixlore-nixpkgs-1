From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Cemu: 2.0-92 -> 2.2
Date: Tue, 22 Oct 2024 08:37:00 +0000
Message-ID: <350100.rc1810240322@nixpkgs.nixlore.dev>
In-Reply-To: <350100.patch.08053c03c108@nixpkgs.nixlore.dev>
References: <350100@nixpkgs.nixlore.dev> <350100.patch.08053c03c108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350100#discussion_r1810240322
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/cemu/package.nix b/pkgs/by-name/ce/cemu/package.nix
> @@ -113,15 +114,20 @@ in stdenv.mkDerivation (finalAttrs: {
> [...]
> -    substituteInPlace src/Common/version.h --replace-fail " (experimental)" "-${tag} (experimental)"
> -    substituteInPlace dependencies/gamemode/lib/gamemode_client.h --replace-fail "libgamemode.so.0" "${gamemode.lib}/lib/libgamemode.so.0"
> -  '';
> +  preConfigure =
> +    let
> +      tag = lib.splitString "." (lib.last (lib.splitString "-" finalAttrs.version));
> +      majorv = builtins.elemAt tag 0;
> +      minorv = builtins.elemAt tag 1;

```suggestion
      major-version = builtins.elemAt tag 0;
      minor-version = builtins.elemAt tag 1;
```

Nit.
