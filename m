From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] surfer: init at v0.2.0
Date: Fri, 05 Jul 2024 02:38:54 +0000
Message-ID: <324637.rc1666172217@nixpkgs.nixlore.dev>
In-Reply-To: <324637.patch.be9a31666067@nixpkgs.nixlore.dev>
References: <324637@nixpkgs.nixlore.dev> <324637.patch.be9a31666067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324637#discussion_r1666172217
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surfer/package.nix b/pkgs/by-name/su/surfer/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [pkg-config];
> +  buildInputs = [openssl wayland libxkbcommon libGL];
> +
> +  # These libraries are dlopen'ed at runtime, but they won't be able to find anything in
> +  # NixOS's path. So force them to be linked.
> +  # This could alternatively be a wrapper which adds LD_LIBRARY_PATH.

would `autoPatchelfHook` work here as well? might be a cleaner option imo
