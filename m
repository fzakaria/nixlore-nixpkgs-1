From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] input-leap: build on Darwin at 3.0.3
Date: Fri, 27 Jun 2025 17:05:45 +0000
Message-ID: <420038.rc2172486960@nixpkgs.nixlore.dev>
In-Reply-To: <420038.rc2167685090@nixpkgs.nixlore.dev>
References: <420038@nixpkgs.nixlore.dev> <420038.rc2167685090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420038#discussion_r2172486960
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/input-leap/default.nix b/pkgs/applications/misc/input-leap/default.nix
> @@ -63,16 +66,11 @@ stdenv.mkDerivation rec {
>      ++ lib.optionals withLibei [
>        libei
>        libportal
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +      pkgsStatic.openssl

What do you mean? Input-leap is seemingly designed to take the static version.

See https://github.com/input-leap/input-leap/blob/b1f2631eec92503628730b471c0399265552d065/CMakeLists.txt#L254
