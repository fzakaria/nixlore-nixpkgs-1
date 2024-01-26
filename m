From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dopewars: init at 1.6.2
Date: Fri, 26 Jan 2024 08:04:51 +0000
Message-ID: <281805.rc1467328718@nixpkgs.nixlore.dev>
In-Reply-To: <281805.r1845225032@nixpkgs.nixlore.dev>
References: <281805@nixpkgs.nixlore.dev> <281805.r1845225032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281805#discussion_r1467328718
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/dopewars/default.nix b/pkgs/games/dopewars/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    sha256 = "sha256-CpgqRYmrfOFxhC7yAS2OqRBi4r3Vesq3+7a0q5rc3vM=";
> +  };
> +
> +  nativeBuildInputs = [ pkg-config autoconf automake curl ];
> +  buildInputs = [ gtk3 ncurses ];
> +
> +  patchPhase = ''
> +  sed -i 's/chmod 2755/chmod 755/' ./src/Makefile.am

Use a proper patch file here rather than a sed command. When Makefile.am changes, the patch file will cause the build to fail with an error message, whereas sed will silently fail.
