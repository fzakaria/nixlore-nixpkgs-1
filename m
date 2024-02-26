From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_libvpl:_patch_to_search_`/run/opengl-drivers/li?= =?utf-8?q?b/`_for_runtime_implem=E2=80=A6?=
Date: Mon, 26 Feb 2024 13:36:37 +0000
Message-ID: <291559.rc1502628034@nixpkgs.nixlore.dev>
In-Reply-To: <291559.patch.e320f9245df0@nixpkgs.nixlore.dev>
References: <291559@nixpkgs.nixlore.dev> <291559.patch.e320f9245df0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291559#discussion_r1502628034
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libvpl/package.nix b/pkgs/by-name/li/libvpl/package.nix
> @@ -32,6 +32,8 @@ stdenv.mkDerivation (finalAttrs: {
>        "-DBUILD_TOOLS=OFF"
>    ];
>  
> +  patches = [ ./opengl-driver-lib.patch ];

Please bring this patch upstream. I would not expect them to want our NixOS specific path in there by default but this could be the starting point for adding a generic mechanism with configurable defaults that we'd then use.
