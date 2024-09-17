From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_dorion:_5.0.1_=E2=86=92_6.7.1;_dorion:_build_fr?= =?utf-8?q?om_source?=
Date: Tue, 17 Sep 2024 19:15:11 +0000
Message-ID: <265771.rc1763775859@nixpkgs.nixlore.dev>
In-Reply-To: <265771.patch.2f51cb1f8f65@nixpkgs.nixlore.dev>
References: <265771@nixpkgs.nixlore.dev> <265771.patch.2f51cb1f8f65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265771#discussion_r1763775859
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dorion/package.nix b/pkgs/by-name/do/dorion/package.nix
> @@ -1,65 +1,164 @@
> [...]
> +    TAURI_RESOURCE_DIR = "${placeholder "out"}/lib";
> +  };
>  
> -    mkdir -pv $out
> -    mv -v {bin,lib,share} $out
> +  postPatch = ''
> +    # disable pre-build script, change distribution dir from an URL to src, and disable auto-updater
> +    rm ../.cargo/config.toml #remove this next update

```suggestion
    # disable pre-build script, change distribution dir from an URL to src, and disable auto-updater
    ls -l ../.cargo/config.toml
    rm ../.cargo/config.toml #remove this next update
```

Check the symlink and perms

~Are you sure you don't want to remove `.cargo/config.toml` which many packages do?~ sourceRoot

`dorion> -r--r--r-- 1 nixbld nixbld 142 Jan  1  1970 ../.cargo/config.toml`

in `gitui` where it works it's
`gitui> -rw-r--r-- 1 nixbld nixbld 216 Jan  1  1970 .cargo/config.toml`
