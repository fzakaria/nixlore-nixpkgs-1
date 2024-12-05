From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/conduwuit: init
Date: Thu, 05 Dec 2024 16:04:44 +0000
Message-ID: <353651.rc1871654475@nixpkgs.nixlore.dev>
In-Reply-To: <353651.patch.5161dce85569@nixpkgs.nixlore.dev>
References: <353651@nixpkgs.nixlore.dev> <353651.patch.5161dce85569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353651#discussion_r1871654475
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/conduwuit/package.nix b/pkgs/by-name/co/conduwuit/package.nix
> @@ -84,9 +85,12 @@ rustPlatform.buildRustPackage rec {
> [...]
> -    tests.version = testers.testVersion {
> -      package = conduwuit;
> -      version = "${version}";
> +    tests = {
> +      inherit (nixosTests) conduwuit;
> +      version = testers.testVersion {
> +        package = conduwuit;
> +        version = "${version}";

```suggestion
        inherit version;
```
