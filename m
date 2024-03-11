From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dcgm: 3.2.5 -> 3.3.5, etc.
Date: Mon, 11 Mar 2024 13:01:48 +0000
Message-ID: <292459.rc1519679749@nixpkgs.nixlore.dev>
In-Reply-To: <292459.rc1513148399@nixpkgs.nixlore.dev>
References: <292459@nixpkgs.nixlore.dev> <292459.rc1513148399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292459#discussion_r1519679749
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/dcgm/default.nix b/pkgs/os-specific/linux/dcgm/default.nix
> @@ -123,7 +124,7 @@ in gcc11Stdenv.mkDerivation rec {
>      fmt_9
>      jsoncpp-static
>      libevent-nossl-static
> -    yaml-cpp
> +    yaml-cpp-static

`yaml-cpp.override { stdenv = gcc11Stdenv; }` also fixes the build--do you prefer it? My point above is that if we do this, we might as well see if we can do it to other dependencies as well. Upstream uses static linking for everything.
