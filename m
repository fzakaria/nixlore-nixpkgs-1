From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Thu, 22 May 2025 00:59:26 +0000
Message-ID: <406740.rc2101425347@nixpkgs.nixlore.dev>
In-Reply-To: <406740.rc2101206170@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.rc2101206170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2101425347
X-GitHub-Login: SomeoneSerge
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

> to make more clear that it's not a function (I mean, you could add __functor but I don't think you want to do that).

I was considering writing `=>` to denote a hashmap (a "memoized function") but that's probably even more obscure
