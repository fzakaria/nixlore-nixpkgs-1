From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openfga-cli: init at 0.4.0
Date: Wed, 08 May 2024 19:34:17 +0000
Message-ID: <310184.rc1594536829@nixpkgs.nixlore.dev>
In-Reply-To: <310184.patch.c3cec35bc5d6@nixpkgs.nixlore.dev>
References: <310184@nixpkgs.nixlore.dev> <310184.patch.c3cec35bc5d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310184#discussion_r1594536829
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openfga-cli/package.nix b/pkgs/by-name/op/openfga-cli/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +, buildGoModule
> +, fetchFromGitHub
> +, installShellFiles
> +}:
> +
> +buildGoModule rec {
> +  pname = "openfga-cli";
> +  version = "0.4.0";

```suggestion
let
  pname = "openfga-cli";
  version = "0.4.0";
in
buildGoModule {
  inherit pname version;
```

Using `rec` is discouraged, you can learn more about it here: https://nix.dev/guides/best-practices#recursive-attribute-set-rec
