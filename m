From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] color-scheme-generator: init at 0.9.2.1
Date: Mon, 09 Dec 2024 02:13:05 +0000
Message-ID: <362977.rc1875183469@nixpkgs.nixlore.dev>
In-Reply-To: <362977.r2487495499@nixpkgs.nixlore.dev>
References: <362977@nixpkgs.nixlore.dev> <362977.r2487495499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362977#discussion_r1875183469
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/color-scheme-generator/package.nix b/pkgs/by-name/co/color-scheme-generator/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "color-scheme-generator";
> +  version = "0.9.2.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "nikolaizombie1";
> +    repo = "color_scheme_generator";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
This is a new argument for `fetchFromGitHub` that we should use instead when referring to tags (as to avoid branches of the same name, for example)
