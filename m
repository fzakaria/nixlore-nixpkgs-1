From: "purefns" <purefns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opencanary: init at 0.9.2
Date: Thu, 14 Mar 2024 03:57:24 +0000
Message-ID: <294580.rc1524173931@nixpkgs.nixlore.dev>
In-Reply-To: <294580.patch.66d838591de4@nixpkgs.nixlore.dev>
References: <294580@nixpkgs.nixlore.dev> <294580.patch.66d838591de4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294580#discussion_r1524173931
X-GitHub-Login: purefns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencanary/package.nix b/pkgs/by-name/op/opencanary/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +  postInstall = ''
> +    # Fixes missing 'pkg_resources' and 'opencanary' modules
> +    wrapProgram $out/bin/opencanaryd \
> +      --prefix PATH : ${python3}/bin \
> +      --suffix PATH : ${lib.makeBinPath propagatedBuildInputs} \
> +      --set NIX_PYTHONPATH "$PYTHONPATH:$out/${python3.sitePackages}"
> +
> +    # Install apparmor profile

I've added an apparmor profile that I've made - testing has gone well, no deny messages from AA in the VM tests.

If there is anyone who is more experienced working with apparmor, I would greatly appreciate a second opinion. I'm sure the permissions can be more strict as well but I'm not sure.
