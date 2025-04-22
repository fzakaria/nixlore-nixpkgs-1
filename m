From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metals: use fixed-point mkDerivation
Date: Tue, 22 Apr 2025 21:42:45 +0000
Message-ID: <399829.rc2054927148@nixpkgs.nixlore.dev>
In-Reply-To: <399829.patch.5178484fffa5@nixpkgs.nixlore.dev>
References: <399829@nixpkgs.nixlore.dev> <399829.patch.5178484fffa5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399829#discussion_r2054927148
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/metals/package.nix b/pkgs/by-name/me/metals/package.nix
> @@ -7,15 +7,15 @@
> [...]
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: rec {
>    pname = "metals";
>    version = "1.5.2";
>  
>    deps = stdenv.mkDerivation {
> -    name = "${pname}-deps-${version}";
> +    name = "${finalAttrs.pname}-deps-${finalAttrs.version}";

```suggestion
    name = "metals-deps-${finalAttrs.version}";
```
see the tracking issue for pname overuse
