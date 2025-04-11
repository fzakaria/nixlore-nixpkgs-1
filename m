From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone-ui: init at 1.0.4
Date: Fri, 11 Apr 2025 07:26:33 +0000
Message-ID: <397879.rc2038961001@nixpkgs.nixlore.dev>
In-Reply-To: <397879.rc2038952963@nixpkgs.nixlore.dev>
References: <397879@nixpkgs.nixlore.dev> <397879.rc2038952963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397879#discussion_r2038961001
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rc/rclone-ui/package.nix b/pkgs/by-name/rc/rclone-ui/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +    webkitgtk_4_1
> +    glib-networking
> +    libappindicator
> +  ];
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/${finalAttrs.pname} \
> +      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath finalAttrs.buildInputs}

I also wanted to know if we are allowed to use `tag` or should I revert to `rev` after the treewide migration a few days back?
