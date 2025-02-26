From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] redisTestHook,memcachedTestHook: init; prevent hanging Darwin build after test failures
Date: Wed, 26 Feb 2025 21:33:11 +0000
Message-ID: <357879.rc1972448921@nixpkgs.nixlore.dev>
In-Reply-To: <357879.patch.74c386d399b8@nixpkgs.nixlore.dev>
References: <357879@nixpkgs.nixlore.dev> <357879.patch.74c386d399b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357879#discussion_r1972448921
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/memcachedTestHook/package.nix b/pkgs/by-name/me/memcachedTestHook/package.nix
> @@ -0,0 +1,18 @@
> [...]
> +  netcat,
> +}:
> +
> +makeSetupHook {
> +  name = "memcached-test-hook";
> +  substitutions = {
> +    memcached = "${lib.getExe memcached}";
> +    nc = "${lib.getExe netcat}";

```suggestion
    memcached = lib.getExe memcached;
    nc = lib.getExe netcat;
```
