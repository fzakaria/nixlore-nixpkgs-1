From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liblapin: init at 0-unstable-2024-05-20
Date: Mon, 20 May 2024 08:42:07 +0000
Message-ID: <313069.rc1606452171@nixpkgs.nixlore.dev>
In-Reply-To: <313069.patch.ddd0c8f0e140@nixpkgs.nixlore.dev>
References: <313069@nixpkgs.nixlore.dev> <313069.patch.ddd0c8f0e140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313069#discussion_r1606452171
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/liblapin/package.nix b/pkgs/by-name/li/liblapin/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    rm -rf src/camera
> +
> +    substituteInPlace Makefile \
> +      --replace-fail "/bin/echo" "echo"
> +  '';
> +
> +  enableParallelBuilding = true;
> +  hardeningDisable = [ "fortify" ];

Maybe add a note about why this is necessary? Or is this something we can fix, submit upstream & `fetchpatch`?
