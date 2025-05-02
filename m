From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis: 7.2.7 -> 8.0.2
Date: Fri, 02 May 2025 22:10:52 +0000
Message-ID: <403628.rc2072198155@nixpkgs.nixlore.dev>
In-Reply-To: <403628.patch.f31f1bf19c69@nixpkgs.nixlore.dev>
References: <403628@nixpkgs.nixlore.dev> <403628.patch.f31f1bf19c69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403628#discussion_r2072198155
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/redis/package.nix b/pkgs/by-name/re/redis/package.nix
> @@ -81,14 +82,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -      --replace 'exec /usr/bin/env' 'exec env'
> +      --replace-fail 'exec /usr/bin/env' 'exec env'
>  
>      sed -i '/^proc wait_load_handlers_disconnected/{n ; s/wait_for_condition 50 100/wait_for_condition 50 500/; }' \
>        tests/support/util.tcl
>  
> +    sed -i '/^proc wait_for_ofs_sync/{n ; s/wait_for_condition 50 100/wait_for_condition 50 500/; }' \
> +      tests/support/util.tcl

```suggestion
    sed -i -e '/^proc wait_load_handlers_disconnected/{n ; s/wait_for_condition 50 100/wait_for_condition 50 500/; }' \
      -e  '/^proc wait_for_ofs_sync/{n ; s/wait_for_condition 50 100/wait_for_condition 50 500/; }' \
      tests/support/util.tcl
```
