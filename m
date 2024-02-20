From: "thanegill" <thanegill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ovftool: init at 4.6.2 for x86_64-darwin
Date: Tue, 20 Feb 2024 20:38:20 +0000
Message-ID: <289999.rc1496466306@nixpkgs.nixlore.dev>
In-Reply-To: <289999.rc1496449236@nixpkgs.nixlore.dev>
References: <289999@nixpkgs.nixlore.dev> <289999.rc1496449236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289999#discussion_r1496466306
X-GitHub-Login: thanegill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/ovftool/default.nix b/pkgs/tools/virtualization/ovftool/default.nix
> @@ -1,149 +1,234 @@
> [...]
> +      libname=$(basename $lib)
> +      install_name_tool -id "$libname" "$lib"
> +      install_name_tool "''${change_args[@]}" "$lib"
> +    done
>    '';
>  
> -  doInstallCheck = true;
> +  # Tests fail on darwin as ovftool tries many things that breaks the sandbox.

I was trying, but ovftool is using some lib that seems to be doing more than one would expect. I'll run the InstallCheck again and see if I can get a list of paths.
