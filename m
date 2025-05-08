From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etherpad-lite: init at 2.3.0
Date: Thu, 08 May 2025 12:54:03 +0000
Message-ID: <404423.rc2079660472@nixpkgs.nixlore.dev>
In-Reply-To: <404423.patch.9ef6ff7289b8@nixpkgs.nixlore.dev>
References: <404423@nixpkgs.nixlore.dev> <404423.patch.9ef6ff7289b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404423#discussion_r2079660472
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/et/etherpad-lite/package.nix b/pkgs/by-name/et/etherpad-lite/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +    runHook preInstall
> +    mkdir -p $out/{lib,bin}
> +    cp -r node_modules ui src doc admin $out/lib
> +    makeWrapper ${lib.getExe nodejs} $out/bin/etherpad-lite \
> +      --inherit-argv0 \
> +      --add-flags "--require tsx/cjs $out/lib/node_modules/ep_etherpad-lite/node/server.ts" \
> +      --suffix PATH : "${lib.makeBinPath [ pnpm ]}" \
> +      --set NODE_PATH "$out/lib/node_modules:$out/lib/node_modules/ep_etherpad-lite/node_modules" \

Please make a folder inside `$out/lib` to avoid conflicting files with other packages..
```suggestion
    mkdir -p $out/{lib/etherpad-lite,bin}
    cp -r node_modules ui src doc admin $out/lib/etherpad-lite
    makeWrapper ${lib.getExe nodejs} $out/bin/etherpad-lite \
      --inherit-argv0 \
      --add-flags "--require tsx/cjs $out/lib/etherpad-lite/node_modules/ep_etherpad-lite/node/server.ts" \
      --suffix PATH : "${lib.makeBinPath [ pnpm ]}" \
      --set NODE_PATH "$out/lib/node_modules:$out/lib/etherpad-lite/node_modules/ep_etherpad-lite/node_modules" \
```
