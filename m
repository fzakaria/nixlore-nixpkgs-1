From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] toml-cli: init at 0.2.3
Date: Tue, 02 Jan 2024 10:17:31 +0000
Message-ID: <271082.rc1439311323@nixpkgs.nixlore.dev>
In-Reply-To: <271082.patch.55a41d555d84@nixpkgs.nixlore.dev>
References: <271082@nixpkgs.nixlore.dev> <271082.patch.55a41d555d84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271082#discussion_r1439311323
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/toml-cli/package.nix b/pkgs/by-name/to/toml-cli/package.nix
> @@ -0,0 +1,32 @@
> +{ lib, fetchCrate, rustPlatform, testers, toml-cli }:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "toml-cli";
> +  version = "0.2.3";
> +
> +  src = fetchCrate {
> +    inherit pname version;

```suggestion
    inherit version;
    pname = "toml-cli";
```
Allow overriding pname.
