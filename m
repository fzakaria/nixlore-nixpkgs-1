From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aicommit2: init at 2.1.5
Date: Thu, 25 Jul 2024 16:13:03 +0000
Message-ID: <329349.rc1691752481@nixpkgs.nixlore.dev>
In-Reply-To: <329349.patch.8a68ecb19620@nixpkgs.nixlore.dev>
References: <329349@nixpkgs.nixlore.dev> <329349.patch.8a68ecb19620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329349#discussion_r1691752481
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/aicommit2/package.nix b/pkgs/by-name/ai/aicommit2/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    mkdir -p $out/{bin,lib/${finalAttrs.pname}}
> +    mv {dist,node_modules} $out/lib/${finalAttrs.pname}
> +    echo "
> +      #!${lib.getExe bash}
> +      ${lib.getExe nodejs} $out/lib/${finalAttrs.pname}/dist/cli.mjs \$@
> +    " > $out/bin/aicommit2
> +
> +    chmod +x $out/bin/aicommit2

Please use makeWrapper.
