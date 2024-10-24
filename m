From: "wizardlink" <wizardlink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zenergy: init at 0-unstable-2024-10-10
Date: Thu, 24 Oct 2024 19:40:23 +0000
Message-ID: <297598.rc1815608628@nixpkgs.nixlore.dev>
In-Reply-To: <297598.rc1638547813@nixpkgs.nixlore.dev>
References: <297598@nixpkgs.nixlore.dev> <297598.rc1638547813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297598#discussion_r1815608628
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

Thank you for the heads-up! Can't believe I hadn't noticed that in the docs.
