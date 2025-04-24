From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ytmdesktop: build from source
Date: Thu, 24 Apr 2025 13:17:04 +0000
Message-ID: <397639.rc2058430891@nixpkgs.nixlore.dev>
In-Reply-To: <397639.rc2038460330@nixpkgs.nixlore.dev>
References: <397639@nixpkgs.nixlore.dev> <397639.rc2038460330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397639#discussion_r2058430891
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yt/ytmdesktop/package.nix b/pkgs/by-name/yt/ytmdesktop/package.nix
> @@ -31,62 +43,123 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -
> -    runHook preUnpack
> +  nativeBuildInputs =
> +    let
> +      # the build process runs `git rev-parse --abbrev-ref HEAD`
> +      fakeGit = writeShellScriptBin "git" ''
> +        echo "v${finalAttrs.version}"
> +      '';

No, this is a bad idea. If there's an easy way to pass a version string in externally, it's preferred.
