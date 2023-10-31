From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] menulibre: init at 2.2.3
Date: Tue, 31 Oct 2023 22:49:46 +0000
Message-ID: <264513.rc1378232879@nixpkgs.nixlore.dev>
In-Reply-To: <264513.rc1378117764@nixpkgs.nixlore.dev>
References: <264513@nixpkgs.nixlore.dev> <264513.rc1378117764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264513#discussion_r1378232879
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/menulibre/package.nix b/pkgs/by-name/me/menulibre/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  ];
> +
> +  postPatch = ''
> +    sed -i "/__menulibre_data_directory__/s@(data_dir)@'$out/share/menulibre'@" setup.py
> +  '';
> +
> +  preBuild = ''
> +    export HOME=$TMPDIR

No reason in particular, I had a look at the [nix documentation](https://github.com/NixOS/nix/blob/e3febfcd532adb23ca05ac465a2b907d6f1a3529/doc/manual/src/language/derivations.md#builder-execution) and it seems like `TMPDIR` is set mostly so that builders don't accidentally interfere with each other.
