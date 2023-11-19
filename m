From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_dorion:_5.0.1_=E2=86=92_6.7.1;_dorion:_build_fr?= =?utf-8?q?om_source?=
Date: Sun, 19 Nov 2023 02:25:01 +0000
Message-ID: <265771.rc1398309919@nixpkgs.nixlore.dev>
In-Reply-To: <265771.patch.2f51cb1f8f65@nixpkgs.nixlore.dev>
References: <265771@nixpkgs.nixlore.dev> <265771.patch.2f51cb1f8f65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265771#discussion_r1398309919
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dorion/package.nix b/pkgs/by-name/do/dorion/package.nix
> @@ -1,65 +1,185 @@
> [...]
> -    runHook postInstall
> +  postPatch = ''
> +    # disable pre-build script and change distribution dir from an URL to src
> +    substituteInPlace tauri.conf.json \
> +      --replace '"beforeBuildCommand": "pnpm build",' '"beforeBuildCommand": "",' \
> +      --replace '"distDir": "https://discord.com/app",' '"distDir": "src",'
> +    # Strip autoupdater
> +    sed -i -e '/"updater\*"/d' tauri.conf.json

It seems this doesn't strip the comma of the line above
Try it:
```
$ nix-shell nixpkgs/ -A dorion
$ unpackPhase
$ cd source/src-tauri/
$ patchPhase
$ cat tauri.conf.json 
```
