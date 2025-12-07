From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] azure-sdk-for-cpp: init at various versions
Date: Sun, 07 Dec 2025 15:34:48 +0000
Message-ID: <348202.rc2596388995@nixpkgs.nixlore.dev>
In-Reply-To: <348202.patch.ef3dc5592822@nixpkgs.nixlore.dev>
References: <348202@nixpkgs.nixlore.dev> <348202.patch.ef3dc5592822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348202#discussion_r2596388995
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1513,6 +1513,8 @@ with pkgs;
>  
>    azure-cli-extensions = recurseIntoAttrs azure-cli.extensions;
>  
> +  azure-sdk-for-cpp = callPackage ../development/libraries/azure-sdk-for-cpp { };

We need Hydra to build it and make it available in the binary cache.

```suggestion
  azure-sdk-for-cpp = recurseIntoAttrs (callPackage ../development/libraries/azure-sdk-for-cpp { });
```
