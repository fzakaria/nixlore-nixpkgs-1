From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rip2: init at 0.9.0
Date: Wed, 06 Nov 2024 12:34:24 +0000
Message-ID: <353742.rc1830946287@nixpkgs.nixlore.dev>
In-Reply-To: <353742.rc1830763785@nixpkgs.nixlore.dev>
References: <353742@nixpkgs.nixlore.dev> <353742.rc1830763785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353742#discussion_r1830946287
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rip2/package.nix b/pkgs/by-name/ri/rip2/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    owner = "MilesCranmer";
> +    repo = pname;
> +    rev = version;
> +    hash = "sha256-9leLWfPilDQHzQRzTUjAFt9olTPEL4GcQgYFWZu3dug=";
> +  };
> +
> +  cargoLock = {
> +    lockFile = ./Cargo.lock;

Currently we insist on using `cargoHash` wherever possible (upstream has `Cargo.lock`, and no Git dependencies) because of the overhead of evaluation and repo size brought by cargo lock. This may change in the future as neither is a completely ideal solution
