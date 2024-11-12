From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tdlib: 1.8.38 -> 1.8.39
Date: Tue, 12 Nov 2024 16:48:34 +0000
Message-ID: <354893.rc1838446128@nixpkgs.nixlore.dev>
In-Reply-To: <354893.patch.23be0bbe8a92@nixpkgs.nixlore.dev>
References: <354893@nixpkgs.nixlore.dev> <354893.patch.23be0bbe8a92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354893#discussion_r1838446128
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/td/tdlib/package.nix b/pkgs/by-name/td/tdlib/package.nix
> @@ -30,11 +32,21 @@ stdenv.mkDerivation {
>      sed -i "/vptr/d" test/CMakeLists.txt
>    '';
>  
> +  passthru.updateScript = writeShellScript "${finalAttrs.pname}-update.sh" ''

We can use `writeShellApplication` to simplify this.
