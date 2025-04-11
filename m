From: "lontivero" <lontivero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update WasabiWallet v2.0.8.1 -> v2.5.1
Date: Fri, 11 Apr 2025 18:55:50 +0000
Message-ID: <395909.rc2040131593@nixpkgs.nixlore.dev>
In-Reply-To: <395909.rc2040003305@nixpkgs.nixlore.dev>
References: <395909@nixpkgs.nixlore.dev> <395909.rc2040003305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395909#discussion_r2040131593
X-GitHub-Login: lontivero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wasabiwallet/package.nix b/pkgs/by-name/wa/wasabiwallet/package.nix
> @@ -58,13 +58,13 @@ stdenv.mkDerivation rec {
>  
>    installPhase = ''
>      mkdir -p $out/opt/${pname} $out/bin $out/share/applications
> -    cp -Rv . $out/opt/${pname}
> +    cp -Rv ./runner/work/WalletWasabi/WalletWasabi/build/linux-x64/* $out/opt/${pname}

Yes, many many times but my experience is very limited. This is how I build it: `nix-build -E 'with import <nixpkgs> {}; callPackage ./package.nix {}'`. After that I run `./result/bin/wasabiwallet-desktop` and it works. The other executables in `./result/bin/` also work well.

If I apply your suggestion the derivation doesn't build.
