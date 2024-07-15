From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librandombytes: init at 20240318
Date: Mon, 15 Jul 2024 15:20:33 +0000
Message-ID: <317781.rc1678005608@nixpkgs.nixlore.dev>
In-Reply-To: <317781.patch.2bc864f50e5b@nixpkgs.nixlore.dev>
References: <317781@nixpkgs.nixlore.dev> <317781.patch.2bc864f50e5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317781#discussion_r1678005608
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librandombytes/package.nix b/pkgs/by-name/li/librandombytes/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +    lib.optionals stdenv.cc.isClang [ "-Qunused-arguments" ]
> +    ++ [
> +      "-D_FORTIFY_SOURCE=2"
> +      "-O1"
> +    ]
> +  );
> +
> +  patches = [ ./environment-variable-tools.patch ];

I would put it just before `postPatch` so that the expression is in the execution order (unpack -> patch -> configure -> build), but it's optional anyway. LGTM otherwise.
