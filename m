From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyobjc-core: init at 10.3.1
Date: Wed, 20 Nov 2024 14:02:58 +0000
Message-ID: <336801.rc1850373997@nixpkgs.nixlore.dev>
In-Reply-To: <336801.rc1848816125@nixpkgs.nixlore.dev>
References: <336801@nixpkgs.nixlore.dev> <336801.rc1848816125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336801#discussion_r1850373997
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyobjc-core/default.nix b/pkgs/development/python-modules/pyobjc-core/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +    # Force it to target our ‘darwinMinVersion’, it’s not recognized correctly:
> +    grep -RF -- '-DPyObjC_BUILD_RELEASE=%02d%02d' | cut -d: -f1 | while IFS= read -r file ; do
> +      sed -r '/-DPyObjC_BUILD_RELEASE=%02d%02d/{s/%02d%02d/${
> +        lib.concatMapStrings (lib.fixedWidthString 2 "0") (
> +          lib.splitString "." stdenv.targetPlatform.darwinMinVersion
> +        )
> +      }/;n;d;}' -i "$file"
> +    done

`darwinMinVersion` probably shouldn’t be used even if it were. Build scripts should get the minimum version from `MACOSX_DEPLOYMENT_TARGET`.
