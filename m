From: "konst-aa" <konst-aa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] akkuPackages.chez-srfi: 0.0.0 -> 0.0.0-unstable-2024-10-31
Date: Thu, 14 Nov 2024 17:35:38 +0000
Message-ID: <355826.rc1842640923@nixpkgs.nixlore.dev>
In-Reply-To: <355826.rc1842056624@nixpkgs.nixlore.dev>
References: <355826@nixpkgs.nixlore.dev> <355826.rc1842056624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355826#discussion_r1842640923
X-GitHub-Login: konst-aa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/akku/overrides.nix b/pkgs/tools/package-management/akku/overrides.nix
> @@ -17,18 +17,27 @@ in
> [...]
>        '';
> +      src = fetchFromGitHub {
> +        owner = "arcfide";
> +        repo = "chez-srfi";
> +        rev = "b424440b94037ace50fc8179f159b7e4c53e59e6";
> +        hash = "sha256-Qg8XveLObiD6bZJ3FQNAgbZepnQHcB2GC+wzh58I5mA=";
> +      };
> +      unpackPhase = "";

I didn't cross my mind. It'd definitely be cleaner, but the build directory seems completely empty, so no SRFIs get installed. I suppose `dontUnpack = true` somehow interferes with `fetchFromGitHub`?

Directory during `preCheck` with `dontUnpack = true`:
```
> drwx------ 3 nixbld nixbld  100 Nov 14 17:26 .
> drwxr-x--- 9 nobody nixbld 4096 Nov 14 17:26 ..
> drwxr-xr-x 4 nixbld nixbld  140 Nov 14 17:26 .akku
> -rw-r--r-- 1 nixbld nixbld  156 Nov 14 17:26 Akku.lock
> -rw------- 1 nixbld nixbld 8450 Nov 14 17:26 env-vars
```

Directory during `preCheck` with `unpackPhase = ""`:
```
> -rw-r--r--  1 nixbld nixbld  145 Jan  1  1970 %3a8.sls
> drwxr-xr-x  2 nixbld nixbld   60 Jan  1  1970 %3a9
> -rw-r--r--  1 nixbld nixbld  156 Jan  1  1970 %3a9.sls
> drwxr-xr-x  2 nixbld nixbld  160 Jan  1  1970 %3a98
> -rw-r--r--  1 nixbld nixbld  211 Jan  1  1970 %3a98.sls
> drwxr-xr-x  3 nixbld nixbld   80 Jan  1  1970 %3a99
> -rw-r--r--  1 nixbld nixbld  373 Jan  1  1970 %3a99.sls
...
```
