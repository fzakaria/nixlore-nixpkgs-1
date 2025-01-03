From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-vet: fix compilation on darwin
Date: Fri, 03 Jan 2025 07:35:04 +0000
Message-ID: <370510.rc1901531994@nixpkgs.nixlore.dev>
In-Reply-To: <370510.patch.438f606c36b5@nixpkgs.nixlore.dev>
References: <370510@nixpkgs.nixlore.dev> <370510.patch.438f606c36b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370510#discussion_r1901531994
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-vet/default.nix b/pkgs/development/tools/rust/cargo-vet/default.nix
> @@ -19,7 +20,10 @@ rustPlatform.buildRustPackage rec {
>  
>    cargoHash = "sha256-M8sZzgSEMIB6pPVaE+tC18MCbwYaYpHOnhrEvm9JTso=";
>  
> -  buildInputs = lib.optional stdenv.hostPlatform.isDarwin Security;
> +  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
> +    Security

```suggestion
```
This one should not be necessary anymore.
