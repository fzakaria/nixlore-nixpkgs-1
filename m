From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmediainfo: add curl support
Date: Tue, 03 Dec 2024 12:31:25 +0000
Message-ID: <358992.rc1867643257@nixpkgs.nixlore.dev>
In-Reply-To: <358992.patch.be632e89e66b@nixpkgs.nixlore.dev>
References: <358992@nixpkgs.nixlore.dev> <358992.patch.be632e89e66b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358992#discussion_r1867643257
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libmediainfo/package.nix b/pkgs/by-name/li/libmediainfo/package.nix
> @@ -10,7 +14,7 @@ stdenv.mkDerivation rec {
>    };
>  
>    nativeBuildInputs = [ autoreconfHook pkg-config ];
> -  buildInputs = [ zlib ];
> +  buildInputs = [ zlib curl ];

```suggestion
  buildInputs = [
      zlib
  ] ++ lib.optionals curlSupport [
      curl
  ];
```
Maybe it would be better to use `lib.optionals`
