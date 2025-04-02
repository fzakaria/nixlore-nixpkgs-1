From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] postgresql: always build with JIT enabled
Date: Wed, 02 Apr 2025 08:01:19 +0000
Message-ID: <391950.rc2024288235@nixpkgs.nixlore.dev>
In-Reply-To: <391950.patch.9f3bea8dca5d@nixpkgs.nixlore.dev>
References: <391950@nixpkgs.nixlore.dev> <391950.patch.9f3bea8dca5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391950#discussion_r2024288235
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -214,6 +215,7 @@ let
>              "out"
>              "dev"
>              "doc"
> +            "jit"

I think it may be useful to add an output check to ensure that LLVM isn't leaked into lib & out.
