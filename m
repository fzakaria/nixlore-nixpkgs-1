From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] separateDebugInfo: tell rustc not to strip
Date: Thu, 11 Jul 2024 18:33:21 +0000
Message-ID: <326346.rc1674498684@nixpkgs.nixlore.dev>
In-Reply-To: <326346.rc1674390051@nixpkgs.nixlore.dev>
References: <326346@nixpkgs.nixlore.dev> <326346.rc1674390051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326346#discussion_r1674498684
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/separate-debug-info.sh b/pkgs/build-support/setup-hooks/separate-debug-info.sh
> @@ -1,7 +1,7 @@
>  export NIX_SET_BUILD_ID=1
>  export NIX_LDFLAGS+=" --compress-debug-sections=zlib"
>  export NIX_CFLAGS_COMPILE+=" -ggdb -Wa,--compress-debug-sections"
> -export NIX_RUSTFLAGS+=" -g"
> +export NIX_RUSTFLAGS+=" -g -C strip=none"

Isn't it pretty obvious that if you strip there won't be debug info?
