From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-verge-rev: 1.7.5 -> 1.7.7; clash-verge-rev: build from source; clash-verge-rev: add bot-wxt1221 as maintainers;
Date: Thu, 22 Aug 2024 09:31:03 +0000
Message-ID: <335998.rc1726701947@nixpkgs.nixlore.dev>
In-Reply-To: <335998.patch.766b1bc091de@nixpkgs.nixlore.dev>
References: <335998@nixpkgs.nixlore.dev> <335998.patch.766b1bc091de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335998#discussion_r1726701947
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clash-verge-rev/package.nix b/pkgs/by-name/cl/clash-verge-rev/package.nix
> @@ -1,66 +1,173 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace ./tauri.conf.json \
> +      --replace-fail '"distDir": "../dist",' '"distDir": "${webui}",' \
> +      --replace-fail '"beforeBuildCommand": "pnpm run web:build"' '"beforeBuildCommand": ""'
> +
> +    mkdir -p ./sidecar
> +    ln -s ${mihomo}/bin/mihomo sidecar/verge-mihomo-${rust.envVars.rustHostPlatform}
> +    ln -s ${mihomo}/bin/mihomo sidecar/verge-mihomo-alpha-${rust.envVars.rustHostPlatform} # people should override mihomo to use alpha build. Because nixpkgs can't maintain alpha build.

```suggestion
    # people should override mihomo to use alpha build. Because nixpkgs can't maintain alpha build.
    ln -s ${mihomo}/bin/mihomo sidecar/verge-mihomo-alpha-${rust.envVars.rustHostPlatform}
```

Does the package even work without it?
