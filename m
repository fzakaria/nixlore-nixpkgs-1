From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mgitstatus: init at 2.2
Date: Sat, 30 Dec 2023 07:36:15 +0000
Message-ID: <277597.rc1438493971@nixpkgs.nixlore.dev>
In-Reply-To: <277597.rc1438396687@nixpkgs.nixlore.dev>
References: <277597@nixpkgs.nixlore.dev> <277597.rc1438396687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277597#discussion_r1438493971
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mg/mgitstatus/package.nix b/pkgs/by-name/mg/mgitstatus/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin $out/man/man1
> +    install -m 755 mgitstatus $out/bin/${pname}
> +    install mgitstatus.1 $out/man/man1

It's in [`installShellFiles`](https://nixos.org/manual/nixpkgs/stable/#installshellfiles), which you can add to the `nativeBuildInputs`. I don't think adding that as a build dependency is the end of the world.
It installs to the correct location (which is `$out/share/man`) and sets appropriate permissions.

A small quibble: Based on the documentation, manpages are supposed to be installed from the `postInstall` hook.
