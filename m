From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] jetbrains: 2025.1.1 -> 2025.1.5
Date: Tue, 01 Jul 2025 12:18:05 +0000
Message-ID: <419026.rc2177457681@nixpkgs.nixlore.dev>
In-Reply-To: <419026.patch.d535e2846743@nixpkgs.nixlore.dev>
References: <419026@nixpkgs.nixlore.dev> <419026.patch.d535e2846743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419026#discussion_r2177457681
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
> @@ -204,18 +204,11 @@ rec {
> [...]
> -              # I think the included gdb has a couple of patches, so we patch it instead of replacing
> -              ls -d $PWD/bin/gdb/linux/*/lib/python3.8/lib-dynload/* |
> -              xargs patchelf \
> -                --replace-needed libssl.so.10 libssl.so \
> -                --replace-needed libcrypto.so.10 libcrypto.so
> -
> -              ls -d $PWD/bin/lldb/linux/*/lib/python3.8/lib-dynload/* |
> +              find $out -name '*.so' |

> ```
> patchelf: missing ELF header
> ```

I'm guessing there are some libs that shouldn't be patched, so we need to filter them out somehow?

I wonder if the previous globs for `gdb` and `lldb` are more accurate than finding _all_ `.so` files in `$out`?
