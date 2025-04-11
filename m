From: "lontivero" <lontivero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update WasabiWallet v2.0.8.1 -> v2.5.1
Date: Fri, 11 Apr 2025 18:35:58 +0000
Message-ID: <395909.rc2040103153@nixpkgs.nixlore.dev>
In-Reply-To: <395909.rc2040003305@nixpkgs.nixlore.dev>
References: <395909@nixpkgs.nixlore.dev> <395909.rc2040003305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395909#discussion_r2040103153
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

Yes, it is and error because that's the path where the github action builds the release and that is not okay. Unfortunately the binaries are there and there is no alternative other than copying from there.

Adding './home` won't work because the files are not there.
