From: "l1npengfih" <l1npengfih@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vault-tasks: 0.6.1 -> 0.8.0
Date: Wed, 08 Jan 2025 08:03:46 +0000
Message-ID: <371811.rc1906668982@nixpkgs.nixlore.dev>
In-Reply-To: <371811.patch.e12eb3ea24df@nixpkgs.nixlore.dev>
References: <371811@nixpkgs.nixlore.dev> <371811.patch.e12eb3ea24df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371811#discussion_r1906668982
X-GitHub-Login: l1npengfih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vault-tasks/package.nix b/pkgs/by-name/va/vault-tasks/package.nix
> @@ -2,20 +2,23 @@
>    lib,
>    fetchFromGitHub,
>    rustPlatform,
> +  nix-update-script,
>  }:
>  rustPlatform.buildRustPackage rec {

nit: `rec` is considered bad practice per https://nix.dev/guides/best-practices.html.

```suggestion
let 
    version = "0.8.0";
in
rustPlatform.buildRustPackage {
    inherit version;
```
