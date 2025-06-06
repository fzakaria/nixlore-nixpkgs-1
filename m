From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.chromadb: fixes
Date: Fri, 06 Jun 2025 15:42:37 +0000
Message-ID: <412528.rc2132431648@nixpkgs.nixlore.dev>
In-Reply-To: <412528.rc2128394404@nixpkgs.nixlore.dev>
References: <412528@nixpkgs.nixlore.dev> <412528.rc2128394404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412528#discussion_r2132431648
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/chromadb/0.nix b/pkgs/development/python-modules/chromadb/0.nix
> @@ -0,0 +1,211 @@
> [...]
> +    homepage = "https://github.com/chroma-core/chroma";
> +    changelog = "https://github.com/chroma-core/chroma/releases/tag/${version}";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [
> +      fab
> +      sarahec
> +    ];
> +    mainProgram = "chroma";

I had to disable `doCheck` as well as `pythonImportsCheck` for aarch64-linux (`doCheck` is only switched off for `chromadb_0` as the later version works. 

I _really_ need to get myself on the community builders so I can test aarch64-linux specifically.
