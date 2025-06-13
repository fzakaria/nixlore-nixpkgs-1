From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.hashicorp.terraform: 2.34.3 -> 2.34.4
Date: Fri, 13 Jun 2025 09:42:19 +0000
Message-ID: <415691.rc2144632473@nixpkgs.nixlore.dev>
In-Reply-To: <415691.rc2138811203@nixpkgs.nixlore.dev>
References: <415691@nixpkgs.nixlore.dev> <415691.rc2138811203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415691#discussion_r2144632473
X-GitHub-Login: rhoriguchi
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

> Thanks for the further explanation. Would love to hear from the maintainers. @rhoriguchi

The reason I've patched the extension, is that it just works like on any other distro. But overriding the config default in the extension would have the same effect. Nothing speaks against it.
