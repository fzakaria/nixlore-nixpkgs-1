From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepfilternet: 0.5.6 -> 0.5.6-unstable-2024-08-15, fix build
Date: Fri, 16 Aug 2024 21:43:14 +0000
Message-ID: <334835.rc1720381165@nixpkgs.nixlore.dev>
In-Reply-To: <334835.patch.9cb4c15fc021@nixpkgs.nixlore.dev>
References: <334835@nixpkgs.nixlore.dev> <334835.patch.9cb4c15fc021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334835#discussion_r1720381165
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deepfilternet/package.nix b/pkgs/by-name/de/deepfilternet/package.nix
> @@ -22,6 +22,10 @@ rustPlatform.buildRustPackage rec {
>      };
>    };
>  
> +  postPatch = ''
> +    ln --force -s ${./Cargo.lock} Cargo.lock

```suggestion
    ln -fs ${./Cargo.lock} Cargo.lock
```
