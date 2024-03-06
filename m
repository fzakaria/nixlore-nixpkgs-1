From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tuxedo-drivers: init at 4.6.1
Date: Wed, 06 Mar 2024 22:19:31 +0000
Message-ID: <293017.rc1515229200@nixpkgs.nixlore.dev>
In-Reply-To: <293017.patch.76427d3992c7@nixpkgs.nixlore.dev>
References: <293017@nixpkgs.nixlore.dev> <293017.patch.76427d3992c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293017#discussion_r1515229200
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tuxedo-drivers/default.nix b/pkgs/os-specific/linux/tuxedo-drivers/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    runHook preInstall
> +
> +    mkdir -p "$out/lib/modules/${kernel.modDirVersion}"
> +
> +    # We have a bigger number of kernel modules in this project, doesnt make sense to list them manually.
> +    for module in `find . -name "*.ko" -type f`; do
> +        mv $module $out/lib/modules/${kernel.modDirVersion}
> +    done

Does `make install` not do the right thing? From reading the upstream Makefile it should. Maybe with some help from `installFlags = [ "INSTALL_MOD_PATH=${placeholder "out"}" ];`
