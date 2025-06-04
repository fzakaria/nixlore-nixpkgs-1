From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plutosvg: init at 0.0.7
Date: Wed, 04 Jun 2025 11:15:13 +0000
Message-ID: <410666.rc2126341638@nixpkgs.nixlore.dev>
In-Reply-To: <410666.patch.f4af63c9866a@nixpkgs.nixlore.dev>
References: <410666@nixpkgs.nixlore.dev> <410666.patch.f4af63c9866a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410666#discussion_r2126341638
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plutosvg/package.nix b/pkgs/by-name/pl/plutosvg/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  outputs = [
> +    "out"
> +    "dev"
> +  ];
> +
> +  patches = [
> +    # https://github.com/sammycage/plutosvg/pull/29
> +    ./0001-Emit-correct-pkg-config-file-if-paths-are-absolute.patch

I apologize for not seeing this before, trying to use it I get:
```
>   Imported target "plutosvg::plutosvg" includes non-existent path
>
>     "/nix/store/jk7v5dwymmbj81i2qbmc2c1c2k5csfpn-plutosvg-0.0.7/include/plutosvg"
>
>   in its INTERFACE_INCLUDE_DIRECTORIES.
```

in that output, there is only one file:
```
╰─λ find /nix/store/jk7v5dwymmbj81i2qbmc2c1c2k5csfpn-plutosvg-0.0.7 -type f
/nix/store/jk7v5dwymmbj81i2qbmc2c1c2k5csfpn-plutosvg-0.0.7/lib/libplutosvg.so.0
``
