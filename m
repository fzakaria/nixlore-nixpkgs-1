From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] file: patch to fix misclassification of some zip files
Date: Sun, 27 Apr 2025 18:43:25 +0000
Message-ID: <402318.rc2062696679@nixpkgs.nixlore.dev>
In-Reply-To: <402318.patch.ae7f8403e055@nixpkgs.nixlore.dev>
References: <402318@nixpkgs.nixlore.dev> <402318.patch.ae7f8403e055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402318#discussion_r2062696679
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/file/default.nix b/pkgs/tools/misc/file/default.nix
> @@ -26,6 +26,12 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-ycx3x8VgxUMTXtxVWvYJ1WGdvvARmX6YjOQKPXXYYIg=";
>    };
>  
> +  patches = [
> +    # https://github.com/file/file/commit/60b2032b96fc185b37fb0f2152e834efb2edad6e
> +    # Fix for misclassification of some zip files
> +    ./PR-571-jschleus-Some-zip-files-are-misclassified-as-data.patch
> +  ];

Did the patch from upstream not apply cleanly? Otherwise you could use `fetchpatch`.
