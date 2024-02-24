From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.continue.continue: init at 0.8.12
Date: Sat, 24 Feb 2024 23:02:17 +0000
Message-ID: <289289.rc1501711207@nixpkgs.nixlore.dev>
In-Reply-To: <289289.patch.ed75c1ad4868@nixpkgs.nixlore.dev>
References: <289289@nixpkgs.nixlore.dev> <289289.patch.ed75c1ad4868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289289#discussion_r1501711207
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -903,6 +903,54 @@ let
> [...]
> +        ];
> +        buildInputs = [
> +          stdenv.cc.cc.lib
> +        ];
> +        postInstall = ''
> +          cd "$out/$installPrefix"
> +          substituteInPlace "out/extension.js" \
> +            --replace 'await showTutorial();' '//await showTutorial();'

```suggestion
            --replace-fail 'await showTutorial();' '//await showTutorial();'
```
