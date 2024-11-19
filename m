From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kittycad-kcl-lsp: init at 0.1.61
Date: Tue, 19 Nov 2024 10:35:26 +0000
Message-ID: <355668.rc1848087717@nixpkgs.nixlore.dev>
In-Reply-To: <355668.patch.892b1f3a1c74@nixpkgs.nixlore.dev>
References: <355668@nixpkgs.nixlore.dev> <355668.patch.892b1f3a1c74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355668#discussion_r1848087717
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kittycad-kcl-lsp/package.nix b/pkgs/by-name/ki/kittycad-kcl-lsp/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "kittycad-kcl-lsp";
> +  version = "0.1.61";
> +
> +  src = fetchFromGitHub {
> +    owner = "KittyCAD";
> +    repo = "kcl-lsp";
> +    rev = "v${version}";

`rev = "refs/tags/v${version}"` is safer if there is ever a branch named the same as the tag
