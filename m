From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] immich-public-proxy: init at 1.5.4, nixos/immich-public-proxy: init module
Date: Mon, 09 Dec 2024 00:27:40 +0000
Message-ID: <362907.rc1875120618@nixpkgs.nixlore.dev>
In-Reply-To: <362907.patch.62780717634c@nixpkgs.nixlore.dev>
References: <362907@nixpkgs.nixlore.dev> <362907.patch.62780717634c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362907#discussion_r1875120618
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich-public-proxy/package.nix b/pkgs/by-name/im/immich-public-proxy/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    # 1.5.3 plus upstreamed nixpkgs patches
> +    rev = "e4d66a5cccf67bb9c3cf7939b39c4569ba064b35";
> +    hash = "sha256-VClwkhuvp6gZNZaTp7gqjHy+4uiGJPJFF/1/Sb4KCRw=";
> +  };
> +in
> +buildNpmPackage {
> +  inherit pname version;
> +  src = "${repo}/app";

```suggestion
  src = fetchFromGitHub { ... };
  
  sourceRoot = "${src.name}/app";
```
