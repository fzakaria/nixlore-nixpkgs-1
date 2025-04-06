From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zint: 2.13.0 -> 2.15.0
Date: Sun, 06 Apr 2025 11:51:20 +0000
Message-ID: <395614.rc2030128476@nixpkgs.nixlore.dev>
In-Reply-To: <395614.rc2030124709@nixpkgs.nixlore.dev>
References: <395614@nixpkgs.nixlore.dev> <395614.rc2030124709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395614#discussion_r2030128476
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/zint/package.nix b/pkgs/by-name/zi/zint/package.nix
> @@ -2,56 +2,45 @@
> [...]
> +    hash = "sha256-+dXIU66HIS2mE0pa99UemMMFBGCYjupUX8P7q3G7Nis=";
>    };
>  
> -  outputs = [
> -    "out"
> -    "dev"
> -  ];
> -

Yeah, I completely forgot to mention this in PR description. Basically, having "out" and "dev" creates some kind of circular dependency, and I wasn't able to figure out what caused this since the builder doesn't provide comprehensive error messages in regard to this:
```
zint> Running phase: fixupPhase
zint> wrapping Qt applications in /nix/store/64r9pc3jd9rldir2bycj073bzbbjmaqs-zint-2.15.0/bin /nix/store/64r9pc3jd9rldir2bycj073bzbbjmaqs-zint-2.15.0/sbin /nix/store/64r9pc3jd9rldir2bycj073bzbbjmaqs-zint-2.15.0/libexec /nix/store/64r9pc3jd9rldir2bycj073bzbbjmaqs-zint-2.15.0/Applications
zint> wrapping /nix/store/64r9pc3jd9rldir2bycj073bzbbjmaqs-zint-2.15.0/bin/zint-qt
zint> wrapping /nix/store/64r9pc3jd9rldir2bycj073bzbbjmaqs-zint-2.15.0/bin/zint
zint> shrinking RPATHs of ELF executables and libraries in /nix/store/64r9pc3jd9rldir2bycj073bzbbjmaqs-zint-2.15.0
zint> shrinking /nix/store/64r9pc3jd9rldir2bycj073bzbbjmaqs-zint-2.15.0/lib/libzint.so.2.15.0.0
zint> shrinking /nix/store/64r9pc3jd9rldir2bycj073bzbbjmaqs-zint-2.15.0/bin/zint-qt
zint> shrinking /nix/store/64r9pc3jd9rldir2bycj073bzbbjmaqs-zint-2.15.0/bin/.zint-qt-wrapped
zint> shrinking /nix/store/64r9pc3jd9rldir2bycj073bzbbjmaqs-zint-2.15.0/bin/.zint-wrapped
zint> shrinking /nix/store/64r9pc3jd9rldir2bycj073bzbbjmaqs-zint-2.15.0/bin/zint
zint> checking for references to /build/ in /nix/store/64r9pc3jd9rldir2bycj073bzbbjmaqs-zint-2.15.0...
zint> gzipping man pages under /nix/store/64r9pc3jd9rldir2bycj073bzbbjmaqs-zint-2.15.0/share/man/
zint> patching script interpreter paths in /nix/store/64r9pc3jd9rldir2bycj073bzbbjmaqs-zint-2.15.0
zint> stripping (with command strip and flags -S -p) in  /nix/store/64r9pc3jd9rldir2bycj073bzbbjmaqs-zint-2.15.0/lib /nix/store/64r9pc3jd9rldir2bycj073bzbbjmaqs-zint-2.15.0/bin
zint> shrinking RPATHs of ELF executables and libraries in /nix/store/arzga9a89qm0lrrl4w85nxikvn6gr6qs-zint-2.15.0-dev
zint> checking for references to /build/ in /nix/store/arzga9a89qm0lrrl4w85nxikvn6gr6qs-zint-2.15.0-dev...
zint> patching script interpreter paths in /nix/store/arzga9a89qm0lrrl4w85nxikvn6gr6qs-zint-2.15.0-dev
zint> Running phase: installCheckPhase
zint> no Makefile or custom installCheckPhase, doing nothing
zint> Running phase: postPatchMkspecs
error: cycle detected in build of '/nix/store/x8hzpm6hsh5fsyh2raz4x67a2sz0vrwj-zint-2.15.0.drv' in the references of output 'dev' from output 'out'
```
I thought that the simplest solution to this would be to just remove separate outputs. I doubt anyone is using those anyway.
