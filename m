From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] immich-public-proxy: init at 1.5.4, nixos/immich-public-proxy: init module
Date: Mon, 09 Dec 2024 00:29:13 +0000
Message-ID: <362907.rc1875121014@nixpkgs.nixlore.dev>
In-Reply-To: <362907.patch.62780717634c@nixpkgs.nixlore.dev>
References: <362907@nixpkgs.nixlore.dev> <362907.patch.62780717634c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362907#discussion_r1875121014
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich-public-proxy/package.nix b/pkgs/by-name/im/immich-public-proxy/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  npmDepsHash = "sha256-dEdEonVS+NFfov+w/wupTtc55ww9zx61n4qFM29mcUY=";
> +
> +  # patch in absolute nix store paths so the process doesn't need to cwd in $out
> +  postInstall = ''
> +    sed -i "/const app =/a // Set the views path to the nix output\napp.set('views', '$out/lib/node_modules/immich-public-proxy/views')" \
> +      $out/lib/node_modules/immich-public-proxy/dist/index.js
> +    substituteInPlace $out/lib/node_modules/immich-public-proxy/dist/index.js --replace-warn \

```suggestion
    substituteInPlace $out/lib/node_modules/immich-public-proxy/dist/index.js --replace-fail \
```
