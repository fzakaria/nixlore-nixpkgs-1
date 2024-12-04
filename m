From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-node-client: init at 5.3.0
Date: Wed, 04 Dec 2024 21:34:28 +0000
Message-ID: <317333.rc1870308585@nixpkgs.nixlore.dev>
In-Reply-To: <317333.patch.159c8401016a@nixpkgs.nixlore.dev>
References: <317333@nixpkgs.nixlore.dev> <317333.patch.159c8401016a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317333#discussion_r1870308585
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neovim-node-client/package.nix b/pkgs/by-name/ne/neovim-node-client/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  postInstall = ''
> +    mkdir -p $out/bin
> +    # Overwrite the unwanted wrapper created by buildNpmPackage
> +    ln -sf $out/lib/node_modules/neovim/bin/cli.js $out/bin/neovim-node-host
> +  '';
> +
> +  meta = {
> +    mainProgram = "node-client";

```suggestion
    mainProgram = "neovim-node-host";
```
