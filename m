From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-productivity: 13.0.10 -> 14.0.5
Date: Tue, 01 Jul 2025 01:02:41 +0000
Message-ID: <421369.rc2176203866@nixpkgs.nixlore.dev>
In-Reply-To: <421369.patch.6a20d8aed09d@nixpkgs.nixlore.dev>
References: <421369@nixpkgs.nixlore.dev> <421369.patch.6a20d8aed09d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421369#discussion_r2176203866
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/super-productivity/package.nix b/pkgs/by-name/su/super-productivity/package.nix
> @@ -7,25 +7,62 @@
> [...]
>  
> -  npmDepsHash = "sha256-l9P11ZvLYiTu/cVPQIw391ZTJ0K+cNPUzoVMsdze2uo=";
> +  # Use custom fetcher for deps because super-productivity uses multiple
> +  # package-lock.json files to manage plugins.  It checks all lock
> +  # files and produces a merged output.  This should still be compatible
> +  # with nix-update.
> +  npmDeps = stdenv.mkDerivation {
> +    pname = pname + "-deps";

nit: I think [reuse of pname is discouraged](https://github.com/NixOS/nixpkgs/issues/277994)

```suggestion
    pname = "super-productivity-deps";
```
