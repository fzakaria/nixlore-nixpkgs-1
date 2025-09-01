From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perfect_dark: init at 0-unstable-2025-08-25
Date: Mon, 01 Sep 2025 17:28:17 +0000
Message-ID: <306767.rc2314387791@nixpkgs.nixlore.dev>
In-Reply-To: <306767.patch.cad17194fe73@nixpkgs.nixlore.dev>
References: <306767@nixpkgs.nixlore.dev> <306767.patch.cad17194fe73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306767#discussion_r2314387791
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/perfect_dark/package.nix b/pkgs/by-name/pe/perfect_dark/package.nix
> @@ -0,0 +1,130 @@
> [...]
> +    + ''
> +      substituteInPlace dist/linux/io.github.fgsfdsfgs.perfect_dark.desktop \
> +        --replace-fail "Exec=io.github.fgsfdsfgs.perfect_dark.sh" \
> +                       "Exec=io.github.fgsfdsfgs.perfect_dark"
> +    '';
> +
> +  preConfigure = ''
> +    patchShebangs --build .

```suggestion
    patchShebangs --build tools/assetmgr
```

(non-blocking): Don't recursively patch all files in source, but only the files we need for building.
