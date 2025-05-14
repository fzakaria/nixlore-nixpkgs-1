From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] telegram-desktop: 5.13.1 -> 5.14.3
Date: Wed, 14 May 2025 09:37:02 +0000
Message-ID: <405944.rc2088515015@nixpkgs.nixlore.dev>
In-Reply-To: <405944.rc2087760822@nixpkgs.nixlore.dev>
References: <405944@nixpkgs.nixlore.dev> <405944.rc2087760822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405944#discussion_r2088515015
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/td/tdlib/package.nix b/pkgs/by-name/td/tdlib/package.nix
> @@ -73,6 +75,11 @@ stdenv.mkDerivation {
>      cmake --build native-build -j $NIX_BUILD_CORES
>    '';
>  
> +  cmakeFlags = [
> +    (lib.cmakeBool "TD_E2E_ONLY" tde2eOnly)
> +    (lib.cmakeBool "TD_INSTALL_STATIC_LIBRARIES" tde2eOnly)

Ah, it should rather not pass those arguments at all if not `tde2eOnly`, instead of turning them off explicitly? So more like:
```nix
cmakeFlags = lib.optionals tde2eOnly [
  "-DTD_E2E_ONLY=ON"
  "-DTD_INSTALL_STATIC_LIBRARIES=ON"
];
```
