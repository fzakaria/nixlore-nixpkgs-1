From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracexec: Packaging improvements
Date: Wed, 08 May 2024 19:18:59 +0000
Message-ID: <310158.rc1594522496@nixpkgs.nixlore.dev>
In-Reply-To: <310158.patch.57bf7a089624@nixpkgs.nixlore.dev>
References: <310158@nixpkgs.nixlore.dev> <310158.patch.57bf7a089624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310158#discussion_r1594522496
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tracexec/package.nix b/pkgs/by-name/tr/tracexec/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +, stdenv
> +, fetchFromGitHub
> +, rustPlatform
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "tracexec";
> +  version = "0.1.0";

```suggestion
let
  pname = "tracexec";
  version = "0.1.0";
in
rustPlatform.buildRustPackage {
  inherit pname version;
```

Using `rec` is discouraged, please take a look at: https://nix.dev/guides/best-practices#recursive-attribute-set-rec
