From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.gen-nvim: init at 2024-05-03
Date: Sun, 23 Mar 2025 20:39:17 +0000
Message-ID: <309123.rc2009236208@nixpkgs.nixlore.dev>
In-Reply-To: <309123.patch.979e9693f1fd@nixpkgs.nixlore.dev>
References: <309123@nixpkgs.nixlore.dev> <309123.patch.979e9693f1fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309123#discussion_r2009236208
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1285,6 +1285,15 @@ in
> [...]
>  
> +  gen-nvim = super.gen-nvim.overrideAttrs {
> +    buildInputs = [ curl ];
> +    patches = [
> +      (replaceVars ./patches/gen.nvim/program_paths.patch {
> +        curl = lib.getExe curl;
> +      })
> +    ];

```suggestion
```
