From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blackbeard: init at 0-unstable-2024-01-02
Date: Wed, 25 Dec 2024 03:35:09 +0000
Message-ID: <367910.rc1897076436@nixpkgs.nixlore.dev>
In-Reply-To: <367910.patch.82f89e0474d2@nixpkgs.nixlore.dev>
References: <367910@nixpkgs.nixlore.dev> <367910.patch.82f89e0474d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367910#discussion_r1897076436
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blackbeard/package.nix b/pkgs/by-name/bl/blackbeard/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  preBuild = ''
> +    export TEMP=$(mktemp -d)
> +    pushd $TEMP
> +    cp ${curl.dev}/lib/pkgconfig/libcurl.pc .
> +    substituteInPlace libcurl.pc \
> +      --replace-fail "${curl.out}" "${curl-impersonate-chrome}" \
> +      --replace-fail "-lcurl" "-lcurl-impersonate-chrome"

This is perhaps a bit silly, but we should probably explain what is happening here. (curl-impersonate-chrome being a fork of curl emulating real browsers, and having to patch curl's existing pkgconfig file since curl-impersonate-chrome doesn't come with one)
