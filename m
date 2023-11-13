From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_dorion:_5.0.1_=E2=86=92_6.7.1;_dorion:_build_fr?= =?utf-8?q?om_source?=
Date: Mon, 13 Nov 2023 13:01:35 +0000
Message-ID: <265771.rc1391087027@nixpkgs.nixlore.dev>
In-Reply-To: <265771.patch.2f51cb1f8f65@nixpkgs.nixlore.dev>
References: <265771@nixpkgs.nixlore.dev> <265771.patch.2f51cb1f8f65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265771#discussion_r1391087027
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dorion/package.nix b/pkgs/by-name/do/dorion/package.nix
> @@ -1,65 +1,190 @@
> [...]
> +# 3. It removes any lines containing the string "updater*".
> +#    This is used for patching out the updater.
> +  postPatch = ''
> +    sed -i \
> +        -e 's#"beforeBuildCommand": "pnpm build",#"beforeBuildCommand": "",#' \
> +        -e 's#"distDir": "https://discord.com/app",#"distDir": "src",#' \
> +        -e '/"updater\*"/d' \
> +        tauri.conf.json

We prefer `substituteInPlace` over `sed` when applicable, since it prints warnings if it fails, and in the future it may be turned into failures. Inline comments are preferred over a long preable, to not burden the reader to perform correspondences while reading.

```suggestion
  postPatch = ''
    # disable pre-build script and change distribution dir from an URL to src
    substituteInPlace tauri.conf.json \
      --replace '"beforeBuildCommand": "pnpm build",' '"beforeBuildCommand": "",' \
      --replace '"distDir": "https://discord.com/app",' '"distDir": "src",'
    # Strip autoupdater
    sed -i -e '/"updater\*"/d' tauri.conf.json
```
