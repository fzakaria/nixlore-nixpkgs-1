From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pnpm.fetchDeps: init
Date: Sun, 19 May 2024 13:16:20 +0000
Message-ID: <290715.rc1606030700@nixpkgs.nixlore.dev>
In-Reply-To: <290715.rc1605899848@nixpkgs.nixlore.dev>
References: <290715@nixpkgs.nixlore.dev> <290715.rc1605899848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290715#discussion_r1606030700
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-pnpm-deps/default.nix b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +        hash' =
> +          if hash != "" then
> +            { outputHash = hash; }
> +          else
> +            {
> +              outputHash = "";
> +              outputHashAlgo = "sha256";
> +            };

It is just supporting `hash`, otherwise this would be `if hash != "" && sha256 != ""`.
