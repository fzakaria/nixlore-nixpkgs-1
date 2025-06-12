From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lm_sensors: 3.6.0 -> 3.6.2
Date: Thu, 12 Jun 2025 06:15:41 +0000
Message-ID: <415786.rc2141798525@nixpkgs.nixlore.dev>
In-Reply-To: <415786.rc2141126800@nixpkgs.nixlore.dev>
References: <415786@nixpkgs.nixlore.dev> <415786.rc2141126800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415786#discussion_r2141798525
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lm/lm_sensors/package.nix b/pkgs/by-name/lm/lm_sensors/package.nix
> @@ -80,28 +63,24 @@ stdenv.mkDerivation {
>      "MANDIR=${placeholder "man"}/share/man"
>      # This is a dependency of the library.
>      "ETCDIR=${placeholder "out"}/etc"
> +    "BUILD_SHARED_LIB=${if stdenv.hostPlatform.isStatic then "0" else "1"}"
> +    "BUILD_STATIC_LIB=${if stdenv.hostPlatform.isStatic then "1" else "0"}"

While verbose, it's very clear what is going on so I favour this way of doing it for readability's sake.
