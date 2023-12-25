From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-good: dlopen libsoup_3 with an absolute path
Date: Mon, 25 Dec 2023 22:24:27 +0000
Message-ID: <276408.rc1436160240@nixpkgs.nixlore.dev>
In-Reply-To: <276408.rc1436159734@nixpkgs.nixlore.dev>
References: <276408@nixpkgs.nixlore.dev> <276408.rc1436159734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276408#discussion_r1436160240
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

i see -- i assumed it was a workaround for the infinite recursion that happens if glib-networking is added the propagatedBuildInputs of libsoup_3.
