From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-good: dlopen libsoup_3 with an absolute path
Date: Mon, 25 Dec 2023 23:18:08 +0000
Message-ID: <276408.rc1436164892@nixpkgs.nixlore.dev>
In-Reply-To: <276408.rc1436159734@nixpkgs.nixlore.dev>
References: <276408@nixpkgs.nixlore.dev> <276408.rc1436159734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276408#discussion_r1436164892
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/good/default.nix b/pkgs/development/libraries/gstreamer/good/default.nix
> @@ -143,6 +153,8 @@ stdenv.mkDerivation rec {
>      libjack2
>    ];
>  
> +  propagatedBuildInputs = libsoup_3.propagatedUserEnvPackages;

> I think we should either decide that leaf packages/shells are responsible for pulling glib-networking

this seems not ideal as that requires adding glib-networking to the 500-1000 packages that are using gstreamer. if a leaf package forgets to add it there is no hard failure. things work until https or proxies (?) are used.

my preference would be to not use it at all nor libsoup and rely on the curl plugin but that plugin doesn't seek correctly and doesn't work with various encoded formats / containers like opus, ogg, webp, etc.

> or that it should be a hard dependency of libsoup and try to load it internally. Not sure how feasible the latter is though, though I am definitely not a fan of this middle road.

putting it in propagatedBuildInputs for libsoup seems better than where it is now, except for the infinite recursion problem. from grepping around in the libsoup and glib source it is not clear to me how it is getting loaded but it seems that glib takes care of scanning and loading the modules in GIO_EXTRA_MODULES. the interface exists for libsoup regardless of if the module is loaded or not, glib just returns an error if libsoup tries to use the functionality and glib-networking is not loaded. there is a function, [g_io_modules_load_all_in_directory](https://docs.gtk.org/gio/func.io_modules_load_all_in_directory.html), that might work. libsoup could call 
`g_io_modules_load_all_in_directory(glib-networking)` at startup. should be easy enough to test. i'll give it a shot.
