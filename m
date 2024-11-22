From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: Build as a standalone without Python
Date: Fri, 22 Nov 2024 12:39:50 +0000
Message-ID: <357113.rc1853854165@nixpkgs.nixlore.dev>
In-Reply-To: <357113.patch.7b67d15f0eed@nixpkgs.nixlore.dev>
References: <357113@nixpkgs.nixlore.dev> <357113.patch.7b67d15f0eed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357113#discussion_r1853854165
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uv/uv/package.nix b/pkgs/by-name/uv/uv/package.nix
> @@ -22,7 +20,7 @@ python3Packages.buildPythonApplication rec {
>      hash = "sha256-Kieh76RUrDEwdL04mvCXOqbXHasMMpXRqp0LwMOIHdM=";
>    };
>  
> -  cargoDeps = rustPlatform.importCargoLock {
> +  cargoLock = {

Now we can use the brand new fetcher that allows us to get rid of our vendored `Cargo.lock`:
```nix
useFetchCargoVendor = true;
cargoHash = "";
```

And of course, `git rm pkgs/by-name/uv/uv/Cargo.lock`
