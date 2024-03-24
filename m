From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] netdata: 1.44.3 -> 1.45.3
Date: Sun, 24 Mar 2024 16:00:25 +0000
Message-ID: <298641.c2016853311@nixpkgs.nixlore.dev>
In-Reply-To: <298641@nixpkgs.nixlore.dev>
References: <298641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298641#issuecomment-2016853311
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Check this patch:
> 
> ```diff
> diff --git a/CMakeLists.txt b/CMakeLists.txt
> index 8bd91c8d..7e1453a8 100644
> --- a/CMakeLists.txt
> +++ b/CMakeLists.txt
> @@ -2138,16 +2138,16 @@ if(NOT CMAKE_INSTALL_PREFIX STREQUAL "")
>    string(REGEX REPLACE "/$" "" CMAKE_INSTALL_PREFIX "${CMAKE_INSTALL_PREFIX}")
>  endif()
> 
> -set(CACHE_DIR "${CMAKE_INSTALL_PREFIX}/var/cache/netdata")
> -set(CONFIG_DIR "${CMAKE_INSTALL_PREFIX}/etc/netdata")
> -set(LIBCONFIG_DIR "${CMAKE_INSTALL_PREFIX}/usr/lib/netdata/conf.d")
> -set(LOG_DIR "${CMAKE_INSTALL_PREFIX}/var/log/netdata")
> -set(PLUGINS_DIR "${CMAKE_INSTALL_PREFIX}/usr/libexec/netdata/plugins.d")
> +set(CACHE_DIR "/var/cache/netdata")
> +set(CONFIG_DIR "/etc/netdata")
> +set(LIBCONFIG_DIR "${CMAKE_INSTALL_PREFIX}/lib/netdata/conf.d")
> +set(LOG_DIR "/var/log/netdata")
> +set(PLUGINS_DIR "${CMAKE_INSTALL_PREFIX}/libexec/netdata/plugins.d")
>  set(VARLIB_DIR "${CMAKE_INSTALL_PREFIX}/var/lib/netdata")
> 
>  # A non-default value is only used when building Debian packages (/var/lib/netdata/www)
>  if(NOT DEFINED WEB_DIR)
> -  set(WEB_DIR "usr/share/netdata/web")
> +  set(WEB_DIR "share/netdata/web")
>  else()
>    string(REGEX REPLACE "^/" "" WEB_DIR "${WEB_DIR}")
>  endif()
> ```
> 
> Duplicate `protobuf`:
> 
> ```
>   buildInputs = [ bash curl jemalloc json_c libuv zlib libyaml protobuf ]
> ...
>      ++ lib.optionals (withCloud || withConnPrometheus) [ protobuf ]
> ```

I already applied in the form of `substituteInPlace` but thanks.
