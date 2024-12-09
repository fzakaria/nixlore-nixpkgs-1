From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hypertimer: init at 0.2.3
Date: Mon, 09 Dec 2024 02:00:53 +0000
Message-ID: <363006.rc1875171679@nixpkgs.nixlore.dev>
In-Reply-To: <363006.patch.616982e9828a@nixpkgs.nixlore.dev>
References: <363006@nixpkgs.nixlore.dev> <363006.patch.616982e9828a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363006#discussion_r1875171679
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hypertimer/package.nix b/pkgs/by-name/hy/hypertimer/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +  ];
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    export HOME=$(mktemp -d)
> +    mkdir -p $HOME/.local/share/godot/export_templates
> +    ln -s "${godot_4-export-templates}" "$HOME/.local/share/godot/export_templates/${godot_version_folder}"

This would be better in the configurePhase IMO
