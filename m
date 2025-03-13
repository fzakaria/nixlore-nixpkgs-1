From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rescript-language-server: init at 1.62.0
Date: Thu, 13 Mar 2025 07:19:49 +0000
Message-ID: <379703.rc1992921796@nixpkgs.nixlore.dev>
In-Reply-To: <379703.patch.246146fb401a@nixpkgs.nixlore.dev>
References: <379703@nixpkgs.nixlore.dev> <379703.patch.246146fb401a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379703#discussion_r1992921796
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8173,6 +8173,11 @@ with pkgs;
>    inherit (callPackage ../development/tools/replay-io { })
>      replay-io replay-node-cli;
>  
> +  rescript-language-server = let
> +    version = "1.62.0";
> +    rescript-editor-analysis = callPackage ../applications/editors/vscode/extensions/chenglou92.rescript-vscode/rescript-editor-analysis.nix { inherit version; };
> +  in callPackage ../by-name/re/rescript-language-server/package.nix { inherit rescript-editor-analysis; };

```suggestion
  rescript-language-server = callPackage ../by-name/re/rescript-language-server/package.nix { rescript-editor-analysis = vscode-extensions.chenglou92.rescript-vscode.rescript-editor-analysis; };
```
This should be more compliant with nixpkgs-vet. It requires the change in the next comment.
