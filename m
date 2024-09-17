From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_dorion:_5.0.1_=E2=86=92_6.7.1;_dorion:_build_fr?= =?utf-8?q?om_source?=
Date: Tue, 17 Sep 2024 19:31:06 +0000
Message-ID: <265771.rc1763793622@nixpkgs.nixlore.dev>
In-Reply-To: <265771.rc1763775859@nixpkgs.nixlore.dev>
References: <265771@nixpkgs.nixlore.dev> <265771.rc1763775859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265771#discussion_r1763793622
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

This fixes the issue.

```suggestion
    # disable pre-build script, change distribution dir from an URL to src, and disable auto-updater
    chmod -R u+w -- "../" # stdenv only `chmod`'s `sourceRoot`
    rm ../.cargo/config.toml #remove this next update
```
