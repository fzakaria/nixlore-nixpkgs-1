From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] blivet-gui: init at 2.5.0
Date: Thu, 07 Nov 2024 09:02:16 +0000
Message-ID: <276662.rc1832298294@nixpkgs.nixlore.dev>
In-Reply-To: <276662.patch.e09aa2ed43d7@nixpkgs.nixlore.dev>
References: <276662@nixpkgs.nixlore.dev> <276662.patch.e09aa2ed43d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276662#discussion_r1832298294
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libblockdev/default.nix b/pkgs/development/libraries/libblockdev/default.nix
> @@ -40,12 +40,18 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> -  outputs = [ "out" "dev" "devdoc" ];
> +  outputs = [ "out" "dev" "devdoc" "python" ];
>  
>    postPatch = ''
>      patchShebangs scripts
> +    substituteInPlace src/python/gi/overrides/Makefile.am \
> +      --replace ''\'''${exec_prefix}' '@PYTHON_EXEC_PREFIX@'

```suggestion
      --replace-fail ''\'''${exec_prefix}' '@PYTHON_EXEC_PREFIX@'
```
