From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] taisei: 1.3.2 -> 1.4.2; modernize; add myself as maintainer
Date: Mon, 04 Nov 2024 22:58:30 +0000
Message-ID: <353696.rc1828505356@nixpkgs.nixlore.dev>
In-Reply-To: <353696.rc1828486571@nixpkgs.nixlore.dev>
References: <353696@nixpkgs.nixlore.dev> <353696.rc1828486571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353696#discussion_r1828505356
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/taisei/package.nix b/pkgs/by-name/ta/taisei/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +  ];
> +
> +  mesonFlags = [
> +    (lib.mesonBool "b_lto" false)
> +    (lib.mesonEnable "install_macos_bundle" false)
> +    (lib.mesonEnable "install_relocatable" false)
> +    (lib.mesonEnable "shader_transpiler" false)
> +  ];

You can force OfBorg to start building earlier by doing `@`ofborg build some-package

(I used `@` instead of @ because I didn't want to actually trigger it)
