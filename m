From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ardour: 8.11 -> 8.12, use finalAttrs pattern
Date: Sun, 15 Jun 2025 13:27:38 +0000
Message-ID: <416831.rc2147966018@nixpkgs.nixlore.dev>
In-Reply-To: <416831.patch.b18313301158@nixpkgs.nixlore.dev>
References: <416831@nixpkgs.nixlore.dev> <416831.patch.b18313301158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416831#discussion_r2147966018
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ardour/default.nix b/pkgs/applications/audio/ardour/default.nix
> @@ -62,16 +62,21 @@
> [...]
>    pname = "ardour";
> -  version = "8.11";
> +  version = "8.12";
> +
> +  majorVersion = lib.versions.major version;
> +in
> +stdenv.mkDerivation (finalAttrs: {
> +  inherit pname version;

This won't work with `overrideAttrs { version = "..."; src = ...; }` so I think you can set the `let` block just after `finalAttrs` (or, alternatively, use the let block only at `bundledContent`, where it's used)

```suggestion
  version = "8.12";

  majorVersion = lib.versions.major version;
in
stdenv.mkDerivation (finalAttrs: let
  majorVersion = lib.versions.major finalAttrs.version;
in {
  pname = "ardour";
  version = "8.12";
```
