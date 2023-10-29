From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luarocks-packages-update: init
Date: Sun, 29 Oct 2023 19:58:25 +0000
Message-ID: <262156.rc1375503142@nixpkgs.nixlore.dev>
In-Reply-To: <262156.rc1375493374@nixpkgs.nixlore.dev>
References: <262156@nixpkgs.nixlore.dev> <262156.rc1375493374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262156#discussion_r1375503142
X-GitHub-Login: teto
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

Thanks for running it, I think it failed with errors that I solved with the luarocks-nix update in staging (not in master yet). I ran the script out of tree for `luarocks-site` and it worked fine. I am not sure how we can improve the error reporting there, the errors can be very technical and different, most likely coming from a bug in luarocks-nix. Next time you see such an error that you feel can be improved, open an issue.
