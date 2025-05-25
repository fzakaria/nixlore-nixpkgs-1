From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-files: fix tests involving io-uring
Date: Sun, 25 May 2025 11:55:29 +0000
Message-ID: <408602.rc2106178101@nixpkgs.nixlore.dev>
In-Reply-To: <408602.patch.e3caaae858fb@nixpkgs.nixlore.dev>
References: <408602@nixpkgs.nixlore.dev> <408602.patch.e3caaae858fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408602#discussion_r2106178101
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-files/package.nix b/pkgs/by-name/co/cosmic-files/package.nix
> @@ -23,7 +26,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    };
>  
>    useFetchCargoVendor = true;
> -  cargoHash = "sha256-7AOdSk9XIXFCDyCus3XgOK3ZBVa4CvX+NFM0jHf7Wbs=";
> +  cargoHash = "sha256-5W6HF/dvZ7mQjodOoOt+GCw2lMg5qV5cH9zbdEyMBls=";
> +  cargoPatches = [
> +    (fetchpatch {
> +      url = "https://github.com/pop-os/cosmic-files/commit/e740cf4968f227a48d12ca9e12f8ae7888d4a6ed.patch";

See pkgs/README.md.  We should not be using fetchpatch for commits that are not upstream.
