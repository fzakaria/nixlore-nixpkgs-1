From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crate2nix: adding a dependency to libsecret
Date: Thu, 05 Dec 2024 07:46:24 +0000
Message-ID: <351068.rc1870835532@nixpkgs.nixlore.dev>
In-Reply-To: <351068.patch.2907b224d59c@nixpkgs.nixlore.dev>
References: <351068@nixpkgs.nixlore.dev> <351068.patch.2907b224d59c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351068#discussion_r1870835532
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crate2nix/package.nix b/pkgs/by-name/cr/crate2nix/package.nix
> @@ -33,6 +35,9 @@ rustPlatform.buildRustPackage rec {
>    doCheck = false;
>  
>    postInstall = ''
> +    ${lib.optionalString stdenv.isLinux ''

```suggestion
    ${lib.optionalString stdenv.hostPlatform.isLinux ''
```
