From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dust: rename from du-dust
Date: Mon, 05 Feb 2024 17:36:25 +0000
Message-ID: <282233.rc1478628834@nixpkgs.nixlore.dev>
In-Reply-To: <282233.patch.e9e9f6adbdfd@nixpkgs.nixlore.dev>
References: <282233@nixpkgs.nixlore.dev> <282233.patch.e9e9f6adbdfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282233#discussion_r1478628834
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/dust/package.nix b/pkgs/by-name/du/dust/package.nix
> @@ -1,14 +1,16 @@
>  { stdenv, lib, fetchFromGitHub, rustPlatform, AppKit, installShellFiles }:
>  
>  rustPlatform.buildRustPackage rec {
> +  # The attribute name has been renamed to `dust`.
> +  # See https://github.com/NixOS/nixpkgs/pull/282233.
>    pname = "du-dust";

```suggestion
  # Originally, this package was under the attribute `du-dust`, since `dust` was taken.
  # Since then, `dust` has been freed up, allowing this package to take that attribute.
  # However in order for tools like `nix-env` to detect package updates, keep `du-dust` for pname.
  pname = "du-dust";
```
