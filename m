From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: make node-based built-in LSPs work on NixOS
Date: Thu, 07 Nov 2024 08:47:19 +0000
Message-ID: <354063.rc1832276133@nixpkgs.nixlore.dev>
In-Reply-To: <354063.patch.7cb44f20f6b3@nixpkgs.nixlore.dev>
References: <354063@nixpkgs.nixlore.dev> <354063.patch.7cb44f20f6b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354063#discussion_r1832276133
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
> @@ -215,6 +218,7 @@ rustPlatform.buildRustPackage rec {
>    postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
>      patchelf --add-rpath ${gpu-lib}/lib $out/libexec/*
>      patchelf --add-rpath ${wayland}/lib $out/libexec/*
> +    wrapProgram $out/libexec/zed-editor --prefix PATH : ${lib.makeBinPath [ nodejs_23 ]}

this should be --suffix, so that local stuff is picked up over what Nix specifies.
