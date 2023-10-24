From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cmake: 3.26.4 -> 3.27.7
Date: Tue, 24 Oct 2023 07:24:29 +0000
Message-ID: <261427.rc1369726881@nixpkgs.nixlore.dev>
In-Reply-To: <261427.patch.48f5ea958091@nixpkgs.nixlore.dev>
References: <261427@nixpkgs.nixlore.dev> <261427.patch.48f5ea958091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261427#discussion_r1369726881
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmake/package.nix b/pkgs/by-name/cm/cmake/package.nix
> @@ -34,17 +40,17 @@ in
> [...]
>  assert lib.subtractLists [ "ncurses" "qt5" ] uiToolkits == [];
>  # Minimal, bootstrap cmake does not have toolkits
> -assert isBootstrap -> (uiToolkits == []);
> +assert isMinimalBuild -> (uiToolkits == []);
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "cmake"
> -    + lib.optionalString isBootstrap "-boot"
> +    + lib.optionalString isMinimalBuild "-boot"

```suggestion
    + lib.optionalString isMinimalBuild "-minimal"
```
