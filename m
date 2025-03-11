From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] element-{web,desktop}: 1.11.91 -> 1.11.95
Date: Tue, 11 Mar 2025 22:17:35 +0000
Message-ID: <381196.rc1990197479@nixpkgs.nixlore.dev>
In-Reply-To: <381196.patch.1a5f1ddb7113@nixpkgs.nixlore.dev>
References: <381196@nixpkgs.nixlore.dev> <381196.patch.1a5f1ddb7113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381196#discussion_r1990197479
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/element-desktop/package.nix b/pkgs/by-name/el/element-desktop/package.nix
> @@ -64,11 +64,12 @@ stdenv.mkDerivation (
>        runHook preBuild
>  
>        yarn --offline run build:ts
> -      yarn --offline run i18n
> +      node node_modules/matrix-web-i18n/scripts/gen-i18n.js
> +      yarn --offline run i18n:sort

This should no longer be necessary.
