From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Tue, 03 Jun 2025 23:21:58 +0000
Message-ID: <406740.rc2125105918@nixpkgs.nixlore.dev>
In-Reply-To: <406740.rc2124389554@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.rc2124389554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2125105918
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/_cuda/db/columnar.nix b/pkgs/development/cuda-modules/_cuda/db/columnar.nix
> @@ -0,0 +1,91 @@
> [...]
> +      diff = lib.concatStringsSep ", " (lib.attrNames sd.onlyRight);
> +    in
> +    [
> +      {
> +        message = "${columnName} defines items outside ${indexName}: ${diff}";
> +        assertion = lib.all (lib.flip builtins.elem (builtins.attrNames index)) (builtins.attrNames column);
> +      }
> +    ];

> the result is the empty attribute set iff

the two attrsets have exactly the same name sets
