From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] premake5: fix build on Darwin and aarch64 (linux & darwin)
Date: Mon, 05 May 2025 02:41:57 +0000
Message-ID: <403805.rc2072789151@nixpkgs.nixlore.dev>
In-Reply-To: <403805.rc2072770231@nixpkgs.nixlore.dev>
References: <403805@nixpkgs.nixlore.dev> <403805.rc2072770231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403805#discussion_r2072789151
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/premake/5.nix b/pkgs/development/tools/misc/premake/5.nix
> @@ -10,49 +10,58 @@
> [...]
> -  patches = [ ./no-curl-ca.patch ];
> +  # patches = [ ./no-curl-ca.patch ];
>    postPatch =
>      ''
>        substituteInPlace contrib/curl/premake5.lua \
> -        --replace "ca = nil" "ca = '${cacert}/etc/ssl/certs/ca-bundle.crt'"
> +        --replace-fail "ca = nil" "ca = '${cacert}/etc/ssl/certs/ca-bundle.crt'"
> +      substituteInPlace premake5.lua \

Ah. I've seen a hack for these situations where the patch patches in with a template string that is then replaced with --replace-fail. But it's a bit tricky and probably not worth doing right now.
