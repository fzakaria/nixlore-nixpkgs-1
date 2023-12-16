From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anime4k: init at 4.0.1
Date: Sat, 16 Dec 2023 19:09:01 +0000
Message-ID: <273830.rc1428890672@nixpkgs.nixlore.dev>
In-Reply-To: <273830.patch.9beb1bbd614d@nixpkgs.nixlore.dev>
References: <273830@nixpkgs.nixlore.dev> <273830.patch.9beb1bbd614d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273830#discussion_r1428890672
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anime4k/package.nix b/pkgs/by-name/an/anime4k/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-OQWJWcDpwmnJJ/kc4uEReaO74dYFlxNQwf33E5Oagb0=";
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm644 $src/glsl/*/*.glsl -t $out

Is `$src` needed? It is the default basedir when inside `installPhase`.
