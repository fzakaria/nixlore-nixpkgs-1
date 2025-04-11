From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages: update on 2025-04-11
Date: Fri, 11 Apr 2025 15:45:34 +0000
Message-ID: <397956.rc2039824431@nixpkgs.nixlore.dev>
In-Reply-To: <397956.rc2039733216@nixpkgs.nixlore.dev>
References: <397956@nixpkgs.nixlore.dev> <397956.rc2039733216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397956#discussion_r2039824431
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/luarocks-packages-updater/updater.py b/pkgs/by-name/lu/luarocks-packages-updater/updater.py
> @@ -231,7 +238,8 @@ def generate_pkg_nix(plug: LuaPlugin):
>          log.debug("running %s", " ".join(cmd))
>  
>          output = subprocess.check_output(cmd, text=True)
> -        output = "callPackage(" + output.strip() + ") {};\n\n"
> +        ## FIXME: luarocks nix command output isn't formatted properly
> +        output = "callPackage(\n" + output.strip() + ") {};\n\n"

calling the formatter on the generated code is a workaround. I've invited you and @GaetanLepage as maintainers of luarock-nix in case you wanna change it.

As for the errors you have, it's easier to spot errors byt launching the program with `--proc=1 --debug DEBUG`.
You can also launch the `luarocks nix --verbose` command yourself and the error is (now) straightforward
