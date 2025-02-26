From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] redisTestHook,memcachedTestHook: init; prevent hanging Darwin build after test failures
Date: Wed, 26 Feb 2025 21:32:50 +0000
Message-ID: <357879.rc1972448411@nixpkgs.nixlore.dev>
In-Reply-To: <357879.patch.aa01fb4e175b@nixpkgs.nixlore.dev>
References: <357879@nixpkgs.nixlore.dev> <357879.patch.aa01fb4e175b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357879#discussion_r1972448411
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/redisTestHook/package.nix b/pkgs/by-name/re/redisTestHook/package.nix
> @@ -0,0 +1,16 @@
> [...]
> +  redis,
> +}:
> +
> +makeSetupHook {
> +  name = "redis-test-hook";
> +  substitutions = {
> +    cli = "${redis}/bin/redis-cli";
> +    server = "${redis}/bin/redis-server";

```suggestion
    cli = lib.getExe' redis "redis-cli";
    server = lib.getExe' redis "redis-server";
```
