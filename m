From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] menulibre: init at 2.2.3
Date: Tue, 31 Oct 2023 20:12:12 +0000
Message-ID: <264513.rc1378117764@nixpkgs.nixlore.dev>
In-Reply-To: <264513.patch.0fb4434d0e90@nixpkgs.nixlore.dev>
References: <264513@nixpkgs.nixlore.dev> <264513.patch.0fb4434d0e90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264513#discussion_r1378117764
X-GitHub-Login: ghost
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

Q: is there a reason for using `$TMPDIR` rather than `$(mktemp -d)` here and below in the passthru tests? grepping around in nixpkgs i see 357 uses of mktemp -d and 201 of `$TMPDIR`
