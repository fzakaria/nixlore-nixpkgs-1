From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.sdras.night-owl: init 2.0.1
Date: Fri, 21 Jun 2024 23:22:41 +0000
Message-ID: <320649.rc1649493422@nixpkgs.nixlore.dev>
In-Reply-To: <320649.patch.d78c0a37dfd7@nixpkgs.nixlore.dev>
References: <320649@nixpkgs.nixlore.dev> <320649.patch.d78c0a37dfd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320649#discussion_r1649493422
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -3962,6 +3962,29 @@ let
> [...]
> +            optimal razzle dazzle.
> +          '';
> +          downloadPage = "https://marketplace.visualstudio.com/items?itemName=sdras.night-owl";
> +          homepage = "https://github.com/sdras/night-owl-vscode-theme";
> +          license = lib.licenses.mit;
> +          maintainers = [ lib.maintainers.pladypus ];
> +        };
> +      };

```suggestion
      sdras.night-owl = buildVscodeMarketplaceExtension rec {
        mktplcRef = {
          name = "night-owl";
          publisher = "sdras";
          version = "2.0.1";
          hash = "sha256-AqfcVV9GYZ+GLgusXfij9z4WzrU9cCHp3sdZb0i6HzE=";
        };
        meta = {
          changelog = "https://github.com/sdras/night-owl-vscode-theme/blob/main/CHANGELOG.md#${builtins.replaceStrings [ "." ] [ "" ] mktplcRef.version}";
          description = "A Visual Studio Code theme named Light Owl for daytime usage";
          longDescription = ''
            A VS Code theme for the night owls out there. Now introducing 
            Light Owl theme for daytime usage. Decisions were based
            on meaningful contrast for reading comprehension and for
            optimal razzle dazzle.
          '';
          downloadPage = "https://marketplace.visualstudio.com/items?itemName=sdras.night-owl";
          homepage = "https://github.com/sdras/night-owl-vscode-theme";
          license = lib.licenses.mit;
          maintainers = [ lib.maintainers.pladypus ];
        };
      };
```

3 changes:
1) rec
2) changelog
3) description
