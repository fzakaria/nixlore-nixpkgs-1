From: "wizardlink" <wizardlink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zenergy: init at 0-unstable-2024-10-10
Date: Sat, 15 Jun 2024 03:46:29 +0000
Message-ID: <297598.rc1640666870@nixpkgs.nixlore.dev>
In-Reply-To: <297598.rc1638547813@nixpkgs.nixlore.dev>
References: <297598@nixpkgs.nixlore.dev> <297598.rc1638547813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297598#discussion_r1640666870
X-GitHub-Login: wizardlink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zenergy/default.nix b/pkgs/os-specific/linux/zenergy/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    substituteInPlace Makefile --replace-fail "PWD modules_install" "PWD INSTALL_MOD_PATH=$out modules_install"
> +  '';
> +
> +  nativeBuildInputs = [ kmod ] ++ kernel.moduleBuildDependencies;
> +
> +  installPhase = ''
> +    make modules_install KDIR=${kernelDirectory}
> +  '';

I searched in the repository for examples and tried to replicate, but in the `installPhase` the `KDIR` environment wasn't set on top of not running `modules_install` with `makeTargets = [ "modules_install" ]`.

Am I missing something?
