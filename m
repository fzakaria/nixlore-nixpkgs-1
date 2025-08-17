From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plex-htpc: init at 1.71.1
Date: Sun, 17 Aug 2025 22:06:07 +0000
Message-ID: <400661.rc2281037224@nixpkgs.nixlore.dev>
In-Reply-To: <400661.patch.05d1ce858b12@nixpkgs.nixlore.dev>
References: <400661@nixpkgs.nixlore.dev> <400661.patch.05d1ce858b12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400661#discussion_r2281037224
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plex-htpc/package.nix b/pkgs/by-name/pl/plex-htpc/package.nix
> @@ -0,0 +1,162 @@
> [...]
> +    unpackPhase = ''
> +      runHook preUnpack
> +      unsquashfs "$src"
> +      cd squashfs-root
> +      runHook postUnpack
> +    '';
> +
> +    dontWrapQtApps = true;

```suggestion
    dontStrip = true;
    dontWrapQtApps = true;
```
