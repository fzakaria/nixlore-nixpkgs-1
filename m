From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages: update on 2025-04-11
Date: Fri, 11 Apr 2025 15:47:16 +0000
Message-ID: <397956.rc2039828345@nixpkgs.nixlore.dev>
In-Reply-To: <397956.rc2039733216@nixpkgs.nixlore.dev>
References: <397956@nixpkgs.nixlore.dev> <397956.rc2039733216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397956#discussion_r2039828345
X-GitHub-Login: khaneliman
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

Thanks, appreciate it! I'll try debugging it some later
