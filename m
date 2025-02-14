From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] owntone: init at 28.11
Date: Fri, 14 Feb 2025 18:17:11 +0000
Message-ID: <380701.rc1956555190@nixpkgs.nixlore.dev>
In-Reply-To: <380701.patch.5501f91084e2@nixpkgs.nixlore.dev>
References: <380701@nixpkgs.nixlore.dev> <380701.patch.5501f91084e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380701#discussion_r1956555190
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ow/owntone/package.nix b/pkgs/by-name/ow/owntone/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +    libunistring.dev
> +    libwebsockets.dev
> +    libxml2
> +    pkg-config
> +    protobufc
> +    sqlite.dev
> +    zlib.dev
> +  ];

I suspect that you have been mixing up build (`nativeBuildInputs`) and run‐time (`buildInputs`) dependencies.

```suggestion
  nativeBuildInputs = [
    autoPatchelfHook
    autoreconfHook
    bison
    flex
    libtool
    gperf
    pkg-config
  ];

  buildInputs = [
    avahi
    curl
    ffmpeg
    gettext
    gnutls
    json_c
    libconfuse
    libevent
    libgcrypt
    libgpg-error
    libplist
    libsodium
    libunistring
    libwebsockets
    libxml2
    protobufc
    sqlite
    zlib
  ];

  passthru.updateScript = nix-update-script { };
```
