From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtsvg: add mingw support
Date: Mon, 18 Mar 2024 21:38:16 +0000
Message-ID: <296184.rc1529318164@nixpkgs.nixlore.dev>
In-Reply-To: <296184.rc1529274082@nixpkgs.nixlore.dev>
References: <296184@nixpkgs.nixlore.dev> <296184.rc1529274082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296184#discussion_r1529318164
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtsvg.nix b/pkgs/development/libraries/qt-6/modules/qtsvg.nix
> @@ -5,11 +5,20 @@
> [...]
>  
>  qtModule {
>    pname = "qtsvg";
>    propagatedBuildInputs = [ qtbase ];
> -  buildInputs = [ libwebp jasper libmng zlib ];
> +  buildInputs = [
> +    libwebp
> +  ] ++ lib.optionals (!stdenv.hostPlatform.isMinGW) [

But in most cases it just means cross compiling or not.
