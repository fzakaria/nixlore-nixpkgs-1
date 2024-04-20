From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add Chirpstack packages
Date: Sat, 20 Apr 2024 19:25:31 +0000
Message-ID: <298209.rc1573378582@nixpkgs.nixlore.dev>
In-Reply-To: <298209.patch.48e5ebc86178@nixpkgs.nixlore.dev>
References: <298209@nixpkgs.nixlore.dev> <298209.patch.48e5ebc86178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298209#discussion_r1573378582
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chirpstack-concentratord/package.nix b/pkgs/by-name/ch/chirpstack-concentratord/package.nix
> @@ -0,0 +1,131 @@
> [...]
> +      cp libloragw/inc/* $out/include/libloragw-sx1302
> +      cp libtools/*.a $out/lib/
> +      cp libtools/inc/* $out/include/
> +    '';
> +
> +    buildDeps = ''
> +      make -C libtools
> +    '';

```suggestion

    preBuild = ''
      make -C libtools
    '';

    installPhase = ''
      mkdir -p $out/{lib,include/libloragw-sx1302}
      cp libloragw/libloragw.a $out/lib/libloragw-sx1302.a
      cp libloragw/inc/* $out/include/libloragw-sx1302
      cp libtools/*.a $out/lib/
      cp libtools/inc/* $out/include/
    '';
```
