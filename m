From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nolibc: init
Date: Tue, 29 Apr 2025 06:35:39 +0000
Message-ID: <402322.rc2065595792@nixpkgs.nixlore.dev>
In-Reply-To: <402322.patch.14e8d8782e84@nixpkgs.nixlore.dev>
References: <402322@nixpkgs.nixlore.dev> <402322.patch.14e8d8782e84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402322#discussion_r2065595792
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nolibc/package.nix b/pkgs/by-name/no/nolibc/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +    sourceRoot=$(echo */tools/include/nolibc)
> +  '';
> +
> +  makeFlags = [ "ARCH=${stdenvNoLibc.hostPlatform.linuxArch}" ];
> +  makeTarget = [ "headers" ];
> +
> +  # The Makefile insists on installing to $(OUTPUT)/sysroot, so we satisfy
> +  # their wish, use the default of current directory, and copy in installPhase.

Might be nice to add a new variable upstream we could use.
