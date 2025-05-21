From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Wed, 21 May 2025 21:32:36 +0000
Message-ID: <406740.rc2101206170@nixpkgs.nixlore.dev>
In-Reply-To: <406740.r2855697661@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.r2855697661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2101206170
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/db/schema.nix b/pkgs/development/cuda-modules/db/schema.nix
> @@ -0,0 +1,413 @@
> [...]
> +            systemNv = mkOption {
> +              type = enum (builtins.attrNames cudb.system.nvidia);
> +              description = ":: SystemStringNvidia";
> +            };
> +            tags = mkOption {
> +              type = SetOfStr;
> +              default = { };
> +              description = ":: CompatibilityTag -> ()";

This type is terrifying, why does it return void? Or is `()` the same as `Unit`?

If it's the latter, I'd recommend writing

```
:: AttrSet CompatibilityTag Unit
```

to make more clear that it's not a function (I mean, you could add `__functor` but I don't think you want to do that).
