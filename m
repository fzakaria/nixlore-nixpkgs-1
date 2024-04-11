From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keydb: init at 6.3.4
Date: Thu, 11 Apr 2024 08:18:47 +0000
Message-ID: <301804.rc1560625094@nixpkgs.nixlore.dev>
In-Reply-To: <301804.rc1558892774@nixpkgs.nixlore.dev>
References: <301804@nixpkgs.nixlore.dev> <301804.rc1558892774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301804#discussion_r1560625094
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keydb/package.nix b/pkgs/by-name/ke/keydb/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-j6qgK6P3Fv+b6k9jwKQ5zW7XLkKbXXcmHKBCQYvwEIU=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace deps/lua/src/Makefile \
> +      --replace "ar rcu" "${stdenv.cc.targetPrefix}ar rcu"

Why is this resolved?
