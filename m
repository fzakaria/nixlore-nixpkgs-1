From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tabby: 0.11.1 -> 0.18.0
Date: Tue, 22 Oct 2024 10:59:35 +0000
Message-ID: <350323.rc1810505564@nixpkgs.nixlore.dev>
In-Reply-To: <350323.patch.6896e06ebf28@nixpkgs.nixlore.dev>
References: <350323@nixpkgs.nixlore.dev> <350323.patch.6896e06ebf28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350323#discussion_r1810505564
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tabby/package.nix b/pkgs/by-name/ta/tabby/package.nix
> @@ -180,8 +183,15 @@ rustPlatform.buildRustPackage {
>      ++ optionals enableCuda cudaBuildInputs
>      ++ optionals enableRocm rocmBuildInputs;
>  
> -  env.LLAMA_CPP_LIB = "${lib.getLib llamaccpPackage}/lib";
> -  patches = [ ./0001-nix-build-use-nix-native-llama-cpp-package.patch ];
> +  postInstall = ''
> +      # NOTE: Project contains a subproject for building llama-server
> +      # But, we already have a derivation for this

```suggestion
    # NOTE: Project contains a subproject for building llama-server
    # But, we already have a derivation for this
```
