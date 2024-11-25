From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darkradiant: init at 3.9.0
Date: Mon, 25 Nov 2024 13:54:11 +0000
Message-ID: <358833.rc1856657343@nixpkgs.nixlore.dev>
In-Reply-To: <358833.patch.8999c8edd855@nixpkgs.nixlore.dev>
References: <358833@nixpkgs.nixlore.dev> <358833.patch.8999c8edd855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358833#discussion_r1856657343
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/darkradiant/package.nix b/pkgs/by-name/da/darkradiant/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace radiantcore/CMakeLists.txt \
> +      --replace-fail "\$ORIGIN/.." "$out/lib/darkradiant"
> +  '';
> +
> +  postInstall = ''
> +    mkdir -p $out/share/man/man1
> +    cp ../man/darkradiant.1 $out/share/man/man1/

Use `installManPage`
