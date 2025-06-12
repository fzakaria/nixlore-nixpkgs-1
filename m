From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libglycin: init at 1.2.1
Date: Thu, 12 Jun 2025 23:05:25 +0000
Message-ID: <410593.rc2143794929@nixpkgs.nixlore.dev>
In-Reply-To: <410593.patch.a08c88765c43@nixpkgs.nixlore.dev>
References: <410593@nixpkgs.nixlore.dev> <410593.patch.a08c88765c43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410593#discussion_r2143794929
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libglycin/package.nix b/pkgs/by-name/li/libglycin/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +    lib.meta.availableOn stdenv.hostPlatform gobject-introspection
> +    && stdenv.hostPlatform.emulatorAvailable buildPackages,
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "libglycin";
> +  version = "1.2.1";
> +
> +  src = fetchFromGitLab {

This could be `fetchCrate` I think? Doesn't matter a lot though.
