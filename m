From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone-ui: init at 1.0.4
Date: Fri, 11 Apr 2025 08:29:11 +0000
Message-ID: <397879.rc2039066447@nixpkgs.nixlore.dev>
In-Reply-To: <397879.rc2038952963@nixpkgs.nixlore.dev>
References: <397879@nixpkgs.nixlore.dev> <397879.rc2038952963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397879#discussion_r2039066447
X-GitHub-Login: acid-bong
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

Use tag, that migration already happened
