From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmlinux-to-elf: init at 0-unstable-2024-07-20
Date: Thu, 14 Nov 2024 16:18:25 +0000
Message-ID: <355647.rc1842525478@nixpkgs.nixlore.dev>
In-Reply-To: <355647.patch.404329d2c6fb@nixpkgs.nixlore.dev>
References: <355647@nixpkgs.nixlore.dev> <355647.patch.404329d2c6fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355647#discussion_r1842525478
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vm/vmlinux-to-elf/package.nix b/pkgs/by-name/vm/vmlinux-to-elf/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  doCheck = false;
> +
> +  dependencies = builtins.attrValues {
> +    inherit (python3.pkgs) zstandard lz4;
> +  };
> +
> +  src = fetchFromGitHub {

Per convention src should be placed earlier in the file, right after pname, version and pyproject (oh yeah, you should also add that)
