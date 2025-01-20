From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fedistar: init at 1.11.0
Date: Mon, 20 Jan 2025 23:21:13 +0000
Message-ID: <366043.rc1922906435@nixpkgs.nixlore.dev>
In-Reply-To: <366043.patch.7d568727cf97@nixpkgs.nixlore.dev>
References: <366043@nixpkgs.nixlore.dev> <366043.patch.7d568727cf97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366043#discussion_r1922906435
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fedistar/package.nix b/pkgs/by-name/fe/fedistar/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +  inherit version pname src;
> +  sourceRoot = "${src.name}/src-tauri";
> +
> +  cargoHash = "sha256-Nsb0UTYSGbMbgtOzo7I3X16Qv61ZeohksrwbB0Xr1Xw=";
> +  postPatch = ''
> +    substituteInPlace ./tauri.conf.json \
> +      --replace '"frontendDist": "../out",' '"frontendDist": "${frontend-build}",' \
> +      --replace '"beforeBuildCommand": "pnpm build",' '"beforeBuildCommand": "",'

`--replace` is deprecated
```suggestion
      --replace-fail '"frontendDist": "../out",' '"frontendDist": "${frontend-build}",' \
      --replace-fail '"beforeBuildCommand": "pnpm build",' '"beforeBuildCommand": "",'
```
