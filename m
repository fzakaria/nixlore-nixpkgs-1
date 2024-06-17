From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysmenu: init at unstable-2024-06-13
Date: Mon, 17 Jun 2024 00:11:14 +0000
Message-ID: <320387.rc1642020260@nixpkgs.nixlore.dev>
In-Reply-To: <320387.patch.5a2f8d17cf51@nixpkgs.nixlore.dev>
References: <320387@nixpkgs.nixlore.dev> <320387.patch.5a2f8d17cf51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320387#discussion_r1642020260
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/sysmenu/package.nix b/pkgs/by-name/sy/sysmenu/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    gtk4-layer-shell
> +  ];
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    make sysmenu
> +    runHook postBuild
> +  '';

sysmenu is already the default target in this makefile, meaning you can remove the target passed to make. We can actually use stdenv's default builder here which already runs make as well, so you can just remove this build phase entirely.
