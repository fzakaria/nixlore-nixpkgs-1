From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inko: 0.15.0 -> 0.18.1
Date: Fri, 28 Mar 2025 10:12:47 +0000
Message-ID: <393949.rc2018310427@nixpkgs.nixlore.dev>
In-Reply-To: <393949.rc2018272008@nixpkgs.nixlore.dev>
References: <393949@nixpkgs.nixlore.dev> <393949.rc2018272008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393949#discussion_r2018310427
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inko/package.nix b/pkgs/by-name/in/inko/package.nix
> @@ -35,7 +35,7 @@ rustPlatform.buildRustPackage rec {
>    ];
>  
>    nativeBuildInputs = [
> -    llvm_16
> +    llvm_17
>      makeWrapper
>    ];

Oh, you don't have to do that. Just adding this would be enough, I imagine:

```nix
{
  lib,
  # ...
  nix-update-script,
}:

rustPlatform.buildRustPackage rec {
  # ...
  passthru.updateScript = nix-update-script { };
}
```
