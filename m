From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-embassy: fix build on darwin
Date: Sat, 03 May 2025 02:41:36 +0000
Message-ID: <403462.rc2072294190@nixpkgs.nixlore.dev>
In-Reply-To: <403462.patch.790abc9b4e3b@nixpkgs.nixlore.dev>
References: <403462@nixpkgs.nixlore.dev> <403462.patch.790abc9b4e3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403462#discussion_r2072294190
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-embassy/package.nix b/pkgs/by-name/ca/cargo-embassy/package.nix
> @@ -18,7 +19,7 @@ rustPlatform.buildRustPackage {
>      hash = "sha256-C8eFQFHYIj2P+zPOKLVBNX97UDVbbcdjbqh5n53ktCU=";
>    };
>  
> -  buildInputs = [
> +  buildInputs = lib.optionals stdenv.isLinux [

```suggestion
  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
```
