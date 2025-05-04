From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] premake5: fix build on Darwin and aarch64 (linux & darwin)
Date: Sun, 04 May 2025 08:42:06 +0000
Message-ID: <403805.rc2072557522@nixpkgs.nixlore.dev>
In-Reply-To: <403805.rc2072340419@nixpkgs.nixlore.dev>
References: <403805@nixpkgs.nixlore.dev> <403805.rc2072340419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403805#discussion_r2072557522
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/premake/5.nix b/pkgs/development/tools/misc/premake/5.nix
> @@ -30,29 +34,33 @@ stdenv.mkDerivation rec {
>    postPatch =
>      ''
>        substituteInPlace contrib/curl/premake5.lua \
> -        --replace "ca = nil" "ca = '${cacert}/etc/ssl/certs/ca-bundle.crt'"
> +        --replace-warn "ca = nil" "ca = '${cacert}/etc/ssl/certs/ca-bundle.crt'"

Could you also apply it to other instances in this PR where you use `--replace-warn` or `--replace-quiet`?
