From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cdrtools: fix riscv64-linux build
Date: Sat, 31 Aug 2024 13:58:45 +0000
Message-ID: <338586.rc1739720459@nixpkgs.nixlore.dev>
In-Reply-To: <338586.patch.2e41a59bbb4f@nixpkgs.nixlore.dev>
References: <338586@nixpkgs.nixlore.dev> <338586.patch.2e41a59bbb4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338586#discussion_r1739720459
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/cd-dvd/cdrtools/default.nix b/pkgs/tools/cd-dvd/cdrtools/default.nix
> @@ -20,6 +20,8 @@ stdenv.mkDerivation rec {
>      ln -sv i386-darwin-clang64.rul RULES/arm64-darwin-cc.rul
>      ln -sv i386-darwin-clang64.rul RULES/arm64-darwin-clang.rul
>      ln -sv i386-darwin-clang64.rul RULES/arm64-darwin-clang64.rul
> +  '' + lib.optionalString stdenv.hostPlatform.isRiscV64 ''
> +    ln -sv i586-linux-cc.rul RULES/riscv64-linux-cc.rul

Can we do these unconditionally? Same for those above.
