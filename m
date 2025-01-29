From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bounty: init at 0.1.0-unstable-25-01-29
Date: Wed, 29 Jan 2025 23:51:43 +0000
Message-ID: <377842.rc1934820233@nixpkgs.nixlore.dev>
In-Reply-To: <377842.patch.a1d450e27848@nixpkgs.nixlore.dev>
References: <377842@nixpkgs.nixlore.dev> <377842.patch.a1d450e27848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377842#discussion_r1934820233
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bounty/package.nix b/pkgs/by-name/bo/bounty/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    repo = "cli";
> +    rev = "a1c8e74b1373ef7e0cc0cef158eeec59d56623fc";
> +    hash = "sha256-sLbEGLvupDWk5FBdu4UZ4ohqMUK/HKAHhpB3oJwRA0c=";
> +  };
> +
> +  cargoHash = "sha256-q+lnEpTsNFuQYQlQGoxZ5vnFUTqGWRMqhK+20H9Ke0I=";
> +
> +  doCheck = true;

A `true` here will probably not work, because some of your tests use the internet and that's not allowed in the nix build sandbox. As I said, either to `false` (which is not the best) or disable individual tests.
