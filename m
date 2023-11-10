From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_dorion:_5.0.1_=E2=86=92_6.7.1;_dorion:_build_fr?= =?utf-8?q?om_source?=
Date: Fri, 10 Nov 2023 23:25:17 +0000
Message-ID: <265771.rc1390016114@nixpkgs.nixlore.dev>
In-Reply-To: <265771.rc1388771484@nixpkgs.nixlore.dev>
References: <265771@nixpkgs.nixlore.dev> <265771.rc1388771484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265771#discussion_r1390016114
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dorion/package.nix b/pkgs/by-name/do/dorion/package.nix
> @@ -1,65 +1,176 @@
> [...]
> +  env.TAURI_RESOURCE_DIR = "${placeholder "out"}/lib";
>  
> -    runHook postInstall
> +  postPatch = ''
> +    substituteInPlace tauri.conf.json \
> +      --replace '"beforeBuildCommand": "pnpm build",' '"beforeBuildCommand": "",' \
> +      --replace '"distDir": "https://discord.com/app",' '"distDir": "src",' \
> +      --replace "$(echo -e ',\n        "updater*"')" ""

At a very least a comment explaining what the `$(echo -e ',\n        "updater*"')` is supposed to fix, but i assume a patch would be more brief
