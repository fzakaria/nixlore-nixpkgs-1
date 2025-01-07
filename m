From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flow-editor: init at 0.2.1
Date: Tue, 07 Jan 2025 17:22:25 +0000
Message-ID: <367866.rc1905814237@nixpkgs.nixlore.dev>
In-Reply-To: <367866.rc1905680135@nixpkgs.nixlore.dev>
References: <367866@nixpkgs.nixlore.dev> <367866.rc1905680135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367866#discussion_r1905814237
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flow-editor/package.nix b/pkgs/by-name/fl/flow-editor/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "neurocyte";
> +    repo = "flow";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-dXWqxV66BwtjOvmreq4+u5+xBI+1v1PAep8RQBK3rlA=";
> +  };
> +  postPatch = ''
> +    ln -s ${callPackage ./build.zig.zon.nix { }} $ZIG_GLOBAL_CACHE_DIR/p

The other packages seem to omit the `artifact = /. + path;` code in their update script:

https://github.com/NixOS/nixpkgs/blob/57248eef6d4bdf9bec07d8e37e7f41ec3297c40d/pkgs/by-name/wa/waylock/update.sh#L11
https://github.com/NixOS/nixpkgs/blob/57248eef6d4bdf9bec07d8e37e7f41ec3297c40d/pkgs/by-name/ri/river/update.sh#L11
