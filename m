From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] theia-ide: init at 1.63.200
Date: Mon, 30 Jun 2025 18:52:44 +0000
Message-ID: <421273.rc2175692136@nixpkgs.nixlore.dev>
In-Reply-To: <421273.patch.f71a9bda920e@nixpkgs.nixlore.dev>
References: <421273@nixpkgs.nixlore.dev> <421273.patch.f71a9bda920e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421273#discussion_r2175692136
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/theia/package.nix b/pkgs/by-name/th/theia/package.nix
> @@ -0,0 +1,305 @@
> [...]
> +    makeWrapper
> +    copyDesktopItems
> +
> +    ## Needed for Compiling the native modules
> +    pkg-config
> +    libsecret
> +    xorg.libxkbfile
> +    xorg.libX11

```suggestion
```
X libraries (at least these two) don't have any executables, so they don't belong in `nativeBuildInputs`. Consider moving to `buildInputs`
