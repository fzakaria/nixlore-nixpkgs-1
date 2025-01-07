From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flow-editor: init at 0.2.1
Date: Tue, 07 Jan 2025 16:01:26 +0000
Message-ID: <367866.rc1905680135@nixpkgs.nixlore.dev>
In-Reply-To: <367866.patch.dcd0629aa1ce@nixpkgs.nixlore.dev>
References: <367866@nixpkgs.nixlore.dev> <367866.patch.dcd0629aa1ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367866#discussion_r1905680135
X-GitHub-Login: GaetanLepage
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

This fails the `nixpkgs-vet` check. I am not sure how to go around it though.
