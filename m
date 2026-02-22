From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bun: init configHook & fetchDeps
Date: Sun, 22 Feb 2026 21:02:37 +0000
Message-ID: <376299.rc2838504530@nixpkgs.nixlore.dev>
In-Reply-To: <376299.patch.b9418dc9e318@nixpkgs.nixlore.dev>
References: <376299@nixpkgs.nixlore.dev> <376299.patch.b9418dc9e318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376299#discussion_r2838504530
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bun/hooks/default.nix b/pkgs/by-name/bu/bun/hooks/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +                --pax-option=exthdr.name=%d/PaxHeaders/%f,delete=atime,delete=ctime \
> +                -czf $out -C $BUN_INSTALL_CACHE_DIR .
> +
> +                runHook postInstall
> +            '';
> +
> +          dontConfigure = args.dontConfigure or true;
> +          dontFixup = args.dontFixup or true;

Not really any reason to make these configurable.
