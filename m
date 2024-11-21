From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbvisualizer: init at 24.2.4
Date: Thu, 21 Nov 2024 22:05:14 +0000
Message-ID: <344225.rc1852970751@nixpkgs.nixlore.dev>
In-Reply-To: <344225.patch.2bd8a88ea5b7@nixpkgs.nixlore.dev>
References: <344225@nixpkgs.nixlore.dev> <344225.patch.2bd8a88ea5b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344225#discussion_r1852970751
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/db/dbvisualizer/package.nix b/pkgs/by-name/db/dbvisualizer/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +in
> +stdenv.mkDerivation (finalAttrs: {
> +  inherit pname;
> +  version = "24.2.2";
> +
> +  src =
> +    let
> +      underscoreVersion = lib.concatStringsSep "_" (lib.splitString "." finalAttrs.version);

You can do `builtins.replaceStrings [ "." ] [ "_" ] finalAttrs.version`
