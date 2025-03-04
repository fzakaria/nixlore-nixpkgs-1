From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] electron-bin: don't wrap inside libexec
Date: Tue, 04 Mar 2025 19:19:40 +0000
Message-ID: <386808.rc1980094458@nixpkgs.nixlore.dev>
In-Reply-To: <386808.patch.afc2613411fb@nixpkgs.nixlore.dev>
References: <386808@nixpkgs.nixlore.dev> <386808.patch.afc2613411fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386808#discussion_r1980094458
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bs/bs-manager/package.nix b/pkgs/by-name/bs/bs-manager/package.nix
> @@ -65,6 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>      mkdir -p $out/bin
>      makeWrapper ${lib.getExe electron} $out/bin/bs-manager \
> +      --set-default ELECTRON_FORCE_IS_PACKAGED 1 \

Would be nice if you could explain a bit about it, in its respective commit message.
