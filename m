From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] parabolic: 2024.5.0 -> 2024.11.1
Date: Sat, 14 Dec 2024 05:20:59 +0000
Message-ID: <363469.rc1884812266@nixpkgs.nixlore.dev>
In-Reply-To: <363469.patch.74631977d9e9@nixpkgs.nixlore.dev>
References: <363469@nixpkgs.nixlore.dev> <363469.patch.74631977d9e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363469#discussion_r1884812266
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libnick/package.nix b/pkgs/by-name/li/libnick/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +      --replace-fail 'includedir=''${prefix}/@CMAKE_INSTALL_INCLUDEDIR@' 'includedir=@CMAKE_INSTALL_FULL_INCLUDEDIR'
> +  '';
> +
> +  passthru = {
> +    tests.pkg-config = testers.hasPkgConfigModules { package = finalAttrs.finalPackage; };
> +  };
> +
> +  updateScript = nix-update-script { };

This should be under `passthru`
