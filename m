From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] visp: init at 3.6.0
Date: Sat, 02 Nov 2024 13:52:07 +0000
Message-ID: <333473.rc1826573023@nixpkgs.nixlore.dev>
In-Reply-To: <333473.patch.83717a8dfed4@nixpkgs.nixlore.dev>
References: <333473@nixpkgs.nixlore.dev> <333473.patch.83717a8dfed4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333473#discussion_r1826573023
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/visp/package.nix b/pkgs/by-name/vi/visp/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +      openblas
> +      opencv
> +      python3Packages.numpy
> +      xorg.libpthreadstubs
> +      zbar
> +      zlib
> +    ]
> +    ++ lib.optionals stdenv.isLinux [

```suggestion
    ++ lib.optionals stdenv.hostPlatform.isLinux [
```
