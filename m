From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.hashicorp.terraform: 2.34.3 -> 2.34.4
Date: Thu, 12 Jun 2025 16:19:21 +0000
Message-ID: <415691.rc2143165963@nixpkgs.nixlore.dev>
In-Reply-To: <415691.rc2138811203@nixpkgs.nixlore.dev>
References: <415691@nixpkgs.nixlore.dev> <415691.rc2138811203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415691#discussion_r2143165963
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/hashicorp.terraform/default.nix b/pkgs/applications/editors/vscode/extensions/hashicorp.terraform/default.nix
> @@ -2,20 +2,29 @@
> [...]
> -    hash = "sha256-kE9xH0cp741aCqhrwFDW+lQxOAsdLNzCCOTWMxd+li0=";
> +    version = "2.34.4";
> +    hash = "sha256-gTU37q7kh51CxqQE7KylSwEK4ubiUU5uihbFew/Fg98=";
>    };
>  
>    postPatch = ''
>      substituteInPlace dist/extension.js \
>        --replace-fail 'this.customBinPath=Ga("terraform").get("languageServer.path")' 'this.customBinPath = Ga("terraform").get("languageServer.path") || '${terraform-ls}/bin/terraform-ls';'

I believe adding:

```nix
  postInstall = ''
    cd "$out/$installPrefix"
    jq '.contributes.configuration[0].properties."terraform.languageServer.path".default = "${terraform-ls}/bin/terraform-ls"' package.json | sponge package.json
  '';
```

Is simply enough.
