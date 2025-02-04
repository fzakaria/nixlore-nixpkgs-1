From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] redisTestHook,memcachedTestHook: init; prevent hanging Darwin build after test failures
Date: Tue, 04 Feb 2025 07:26:18 +0000
Message-ID: <357879.rc1940630362@nixpkgs.nixlore.dev>
In-Reply-To: <357879.rc1929043590@nixpkgs.nixlore.dev>
References: <357879@nixpkgs.nixlore.dev> <357879.rc1929043590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357879#discussion_r1940630362
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/memcachedTestHook/package.nix b/pkgs/by-name/me/memcachedTestHook/package.nix
> @@ -0,0 +1,17 @@
> [...]
> +}:
> +
> +makeSetupHook {
> +  name = "memcached-test-hook";
> +  propagatedBuildInputs = [
> +    memcached
> +    netcat
> +  ];

True, I pushed a fix using `substitutions` (`makeSetupHook` has no `buildInputs`)
