From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luarocks-packages-update: init
Date: Sun, 29 Oct 2023 18:45:05 +0000
Message-ID: <262156.rc1375493374@nixpkgs.nixlore.dev>
In-Reply-To: <262156.patch.d0c75fc43b03@nixpkgs.nixlore.dev>
References: <262156@nixpkgs.nixlore.dev> <262156.patch.d0c75fc43b03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262156#discussion_r1375493374
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/updater/updater.py b/pkgs/development/lua-modules/updater/updater.py
> @@ -201,7 +196,7 @@ def generate_pkg_nix(plug: LuaPlugin):
>  
>      log.debug("running %s", " ".join(cmd))
>  
> -    output = subprocess.check_output(cmd, env=custom_env, text=True)
> +    output = subprocess.check_output(cmd, text=True)

suggestion: Not directly related to this PR. I just ran the updater to test it and it failed with a large stack trace (because `luarocks-nix` failed with a non-zero exit code).
Maybe we should add some error handling here, and output the package that caused the error + the luarocks output.
