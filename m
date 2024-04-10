From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyright: repackage using buildNpmPackage
Date: Wed, 10 Apr 2024 20:22:47 +0000
Message-ID: <302680.rc1560015501@nixpkgs.nixlore.dev>
In-Reply-To: <302680@nixpkgs.nixlore.dev>
References: <302680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302680#discussion_r1560015501
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -4,7 +4,7 @@
>  , callPackage
>  , vscode-utils
>  , asciidoctor
> -, nodePackages
> +, pyright

```suggestion
```
- Please split commit for `vscode-extension`:
  - `vscode-extensions.ms-python.vscode-pylance: xxxx` Such that it can be built separately.
- As a new parameter is necessary, it is ideal to split the extension to it's own directory to avoid polluting the parameters list. (That is going to be eventually cleaned-up on upgrades.)
