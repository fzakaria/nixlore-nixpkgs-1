From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] immich-public-proxy: init at 1.5.4, nixos/immich-public-proxy: init module
Date: Mon, 09 Dec 2024 03:37:02 +0000
Message-ID: <362907.rc1875283148@nixpkgs.nixlore.dev>
In-Reply-To: <362907.patch.62780717634c@nixpkgs.nixlore.dev>
References: <362907@nixpkgs.nixlore.dev> <362907.patch.62780717634c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362907#discussion_r1875283148
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich-public-proxy/package.nix b/pkgs/by-name/im/immich-public-proxy/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  # patch in absolute nix store paths so the process doesn't need to cwd in $out
> +  postPatch = ''
> +    substituteInPlace src/index.ts --replace-fail \
> +      "const app = express()" \
> +      "const app = express()
> +    // Set the views path to the nix output
> +    app.set('views', '$out/lib/node_modules/immich-public-proxy/views')"
> +    substituteInPlace src/index.ts --replace-fail \

```suggestion
    --replace-fail \
```
