From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dcgm: 3.2.5 -> 3.3.5, etc.
Date: Fri, 15 Mar 2024 19:16:03 +0000
Message-ID: <292459.rc1526727713@nixpkgs.nixlore.dev>
In-Reply-To: <292459.rc1513148399@nixpkgs.nixlore.dev>
References: <292459@nixpkgs.nixlore.dev> <292459.rc1513148399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292459#discussion_r1526727713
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

I pushed some changes to parameterize static-ness on DCGM. It's a bit silly at the moment since I've confirmed that DCGM's build only allows `yaml-cpp` to *actually* be linked dynamically. So setting `static = false` really only affects `yaml-cpp`, but the machinery is in place that allows us to improve it over time with fewer changes.
