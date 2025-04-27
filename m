From: "txkyel" <txkyel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] file: patch to fix misclassification of some zip files
Date: Sun, 27 Apr 2025 22:36:08 +0000
Message-ID: <402318.rc2062738103@nixpkgs.nixlore.dev>
In-Reply-To: <402318.rc2062696679@nixpkgs.nixlore.dev>
References: <402318@nixpkgs.nixlore.dev> <402318.rc2062696679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402318#discussion_r2062738103
X-GitHub-Login: txkyel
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

We can't use `fetchpatch` for this package https://github.com/NixOS/nixpkgs/blob/1bf484031ff1d197940395351cbfdcd53e4b728c/pkgs/tools/misc/file/default.nix#L12-L15

Also the upstream patch doesn't entirely apply cleanly due to a prior unrelated commit https://github.com/file/file/commit/f7d05cade99ff4819b4de70445511037000f6b14. I had simply removed the comment diff when applying similarly to how this has been patched by [archlinux](https://gitlab.archlinux.org/archlinux/packaging/packages/file/-/commit/8004cbb712a714a4ce834c9d5dee6e1c8dbf8ff1).
