From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig.hook: do not print empty lines in build output
Date: Sun, 20 Apr 2025 02:58:54 +0000
Message-ID: <400090.rc2051622592@nixpkgs.nixlore.dev>
In-Reply-To: <400090.patch.8b64942df039@nixpkgs.nixlore.dev>
References: <400090@nixpkgs.nixlore.dev> <400090.patch.8b64942df039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400090#discussion_r2051622592
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/setup-hook.sh b/pkgs/development/compilers/zig/setup-hook.sh
> @@ -8,6 +8,10 @@ function zigSetGlobalCacheDir {
>      export ZIG_GLOBAL_CACHE_DIR
>  }
>  
> +function zigSetTermDumb {
> +    export TERM=dumb
> +}
> +

This is going to trigger globally, let's put it in with the zig phases but like this: `TERM=dumb zig ...`
