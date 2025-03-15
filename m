From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphql-language-service-cli: init at 3.5.0
Date: Sat, 15 Mar 2025 13:47:12 +0000
Message-ID: <384397.rc1996866664@nixpkgs.nixlore.dev>
In-Reply-To: <384397.patch.d872a2a57e6c@nixpkgs.nixlore.dev>
References: <384397@nixpkgs.nixlore.dev> <384397.patch.d872a2a57e6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384397#discussion_r1996866664
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graphql-language-service-cli/package.nix b/pkgs/by-name/gr/graphql-language-service-cli/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +    # just bundle what we need
> +    cp ${./esbuild.js} esbuild.js
> +    node esbuild.js
> +
> +    # copy package.json for --version command
> +    mv {out/graphql.js,package.json} $out/lib
> +
> +    makeWrapper ${nodejs}/bin/node $out/bin/graphql-lsp \

```suggestion
    makeWrapper ${lib.getExe nodejs} $out/bin/graphql-lsp \
```
