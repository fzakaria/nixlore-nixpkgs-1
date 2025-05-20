From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-files: fix tests involving io-uring
Date: Tue, 20 May 2025 20:39:27 +0000
Message-ID: <408602.rc2098837815@nixpkgs.nixlore.dev>
In-Reply-To: <408602.patch.e3caaae858fb@nixpkgs.nixlore.dev>
References: <408602@nixpkgs.nixlore.dev> <408602.patch.e3caaae858fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408602#discussion_r2098837815
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-files/package.nix b/pkgs/by-name/co/cosmic-files/package.nix
> @@ -23,7 +25,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    };
>  
>    useFetchCargoVendor = true;
> -  cargoHash = "sha256-7AOdSk9XIXFCDyCus3XgOK3ZBVa4CvX+NFM0jHf7Wbs=";
> +  cargoHash = "sha256-5W6HF/dvZ7mQjodOoOt+GCw2lMg5qV5cH9zbdEyMBls=";
> +  cargoPatches = [
> +    ./0001-cherry-pick-commits-necessary-to-temporarily-disable.patch

Can't this be `fetchpatch`ed, and moved to `patches` instead of `cargoPatches` to avoid IFD?
