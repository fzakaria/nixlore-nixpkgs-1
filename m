From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-verge-rev: 1.7.7 -> 2.0.0
Date: Sat, 23 Nov 2024 09:03:44 +0000
Message-ID: <358333.rc1855154884@nixpkgs.nixlore.dev>
In-Reply-To: <358333.patch.58bde2c4687a@nixpkgs.nixlore.dev>
References: <358333@nixpkgs.nixlore.dev> <358333.patch.58bde2c4687a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358333#discussion_r1855154884
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clash-verge-rev/unwrapped.nix b/pkgs/by-name/cl/clash-verge-rev/unwrapped.nix
> @@ -3,38 +3,36 @@
> [...]
> +
>      substituteInPlace ./tauri.conf.json \
> -      --replace-fail '"distDir": "../dist",' '"distDir": "${webui}",' \
> +      --replace-fail '"frontendDist": "../dist",' '"frontendDist": "${webui}",' \
>        --replace-fail '"beforeBuildCommand": "pnpm run web:build"' '"beforeBuildCommand": ""'
> -    sed -i -e '/externalBin/d' -e '/resources/d' tauri.conf.json
> +
> +    sed -i -e '/externalBin/d' -e '/resources/d' ./tauri.conf.json

```suggestion
    sed -i -e '/externalBin/d' -e '/resources/d' ./tauri.conf.json
    sed -i -e '/sidecar/d' -e '/resources/d' tauri.linux.conf.json
```
