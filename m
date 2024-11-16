From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firefox: enable darwin builds; also some of its derivatives (thunderbird, librewolf, floorp)
Date: Sat, 16 Nov 2024 20:41:24 +0000
Message-ID: <350384.rc1845235879@nixpkgs.nixlore.dev>
In-Reply-To: <350384.patch.cd813611a445@nixpkgs.nixlore.dev>
References: <350384@nixpkgs.nixlore.dev> <350384.patch.cd813611a445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350384#discussion_r1845235879
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -259,11 +266,17 @@ buildStdenv.mkDerivation {
>    postPatch = ''
>      rm -rf obj-x86_64-pc-linux-gnu
>      patchShebangs mach build
> +  '' + lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    # build system doesn't honor BINDGEN_EXTRA_CLANG_ARGS at all; enforce access to SDK
> +    # Consider removing after https://github.com/NixOS/nixpkgs/pull/349555 lands in master

349555 has landed in master https://nixpk.gs/pr-tracker.html?pr=349555
