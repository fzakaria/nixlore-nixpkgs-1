From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unity-test: refactor, add configuration options, pkg-config output, and check phase
Date: Tue, 24 Jun 2025 06:18:17 +0000
Message-ID: <388787.rc2163052466@nixpkgs.nixlore.dev>
In-Reply-To: <388787.patch.c811cf1dbb96@nixpkgs.nixlore.dev>
References: <388787@nixpkgs.nixlore.dev> <388787.patch.c811cf1dbb96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388787#discussion_r2163052466
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unity-test/package.nix b/pkgs/by-name/un/unity-test/package.nix
> @@ -16,13 +31,71 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      license = lib.licenses.mit;
> -    maintainers = [ lib.maintainers.i01011001 ];
> +    platforms = lib.platforms.all;
> +    pkgConfigModules = [ "unity" ];
> +    maintainers = [
> +      lib.maintainers.i01011001
> +      lib.maintainers.RossSmyth
> +    ];

```suggestion
    maintainers = with lib.maintainers; [
      i01011001
      RossSmyth
    ];
```
nit
