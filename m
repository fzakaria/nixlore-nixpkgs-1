From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-html-languageserver: init at 1.101.2
Date: Fri, 01 Aug 2025 04:46:08 +0000
Message-ID: <422691.rc2246885479@nixpkgs.nixlore.dev>
In-Reply-To: <422691.patch.87821a2ef75b@nixpkgs.nixlore.dev>
References: <422691@nixpkgs.nixlore.dev> <422691.patch.87821a2ef75b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422691#discussion_r2246885479
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vs/vscode-html-languageserver/package.nix b/pkgs/by-name/vs/vscode-html-languageserver/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    tsc -p .
> +    runHook postBuild
> +  '';
> +
> +  dontNpmBuild = true;
> +
> +  postInstall = ''
> +    makeBinaryWrapper ${nodejs}/bin/node $out/bin/vscode-html-languageserver \

```suggestion
    makeBinaryWrapper ${lib.getExe' nodejs "node"} $out/bin/vscode-html-languageserver \
```
