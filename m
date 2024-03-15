From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dcgm: 3.2.5 -> 3.3.5, etc.
Date: Fri, 15 Mar 2024 15:58:14 +0000
Message-ID: <292459.rc1526500267@nixpkgs.nixlore.dev>
In-Reply-To: <292459.rc1513148399@nixpkgs.nixlore.dev>
References: <292459@nixpkgs.nixlore.dev> <292459.rc1513148399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292459#discussion_r1526500267
X-GitHub-Login: SomeoneSerge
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

I think it's best that we choose between static/dynamic linkage based on `hostPlatform.isStatic`. You can rewrite the other dependencies accordingly too if you feel up to it. It would be nice if you did, but it's not necessary for this PR
