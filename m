From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zenergy: init at 0-unstable-2024-10-10
Date: Thu, 24 Oct 2024 18:37:18 +0000
Message-ID: <297598.rc1815542793@nixpkgs.nixlore.dev>
In-Reply-To: <297598.rc1638547813@nixpkgs.nixlore.dev>
References: <297598@nixpkgs.nixlore.dev> <297598.rc1638547813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297598#discussion_r1815542793
X-GitHub-Login: Artturin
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

`  installTargets = [ "modules_install" ];` works
