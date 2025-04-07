From: "scriptod911" <scriptod911@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freedownloadmanager: init at 6.26.1.6177
Date: Mon, 07 Apr 2025 10:22:11 +0000
Message-ID: <396271.rc2030940992@nixpkgs.nixlore.dev>
In-Reply-To: <396271.rc2030924268@nixpkgs.nixlore.dev>
References: <396271@nixpkgs.nixlore.dev> <396271.rc2030924268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396271#discussion_r2030940992
X-GitHub-Login: scriptod911
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freedownloadmanager/package.nix b/pkgs/by-name/fr/freedownloadmanager/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +
> +  preFixup = ''
> +    local lib_dir="$out/opt/freedownloadmanager/lib"
> +    rm -vf $lib_dir/libQt6*.so.6
> +    rm -vf $lib_dir/libicu*.so.*
> +    rm -vf $lib_dir/libcrypto.so*
> +    rm -vf $lib_dir/libssl.so*
> +    rm -vrf $out/opt/freedownloadmanager/qml

Turns out I have nix-ld as well so I didn't run into such issues. But yeah I will remove that. 

This is my output:

```nix
qt.multimedia.symbolsresolver: Couldn't load pipewire-0.3 library
qt.multimedia.symbolsresolver: Couldn't resolve pipewire-0.3 symbols
qt.sql.sqlite: Unsupported option 'PRAGMA journal_mode=WAL'
```
