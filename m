From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-files: fix tests involving io-uring
Date: Wed, 21 May 2025 04:39:54 +0000
Message-ID: <408602.rc2099298478@nixpkgs.nixlore.dev>
In-Reply-To: <408602.rc2098837815@nixpkgs.nixlore.dev>
References: <408602@nixpkgs.nixlore.dev> <408602.rc2098837815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408602#discussion_r2099298478
X-GitHub-Login: thefossguy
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

We're updating the `Cargo.lock` file here. If we use `patches`, that patch will be applied after Nix creates vendored dependencies and will fail. Therefore, it must be in `cargoPatches`. 

I haven't pushed this patch on my fork so can't use `fetchpatch`. I'll do that so there's less unnecessary code in the nixpkgs repository.

Finally, about IFD, I'm not sure how that applies in our case. There's no IFD here?
