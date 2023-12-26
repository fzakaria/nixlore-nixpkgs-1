From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-good: dlopen libsoup_3 with an absolute path
Date: Tue, 26 Dec 2023 01:51:12 +0000
Message-ID: <276408.rc1436189702@nixpkgs.nixlore.dev>
In-Reply-To: <276408.rc1436159734@nixpkgs.nixlore.dev>
References: <276408@nixpkgs.nixlore.dev> <276408.rc1436159734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276408#discussion_r1436189702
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


> > this seems not ideal as that requires adding glib-networking to the 500-1000 packages that are using gstreamer. if a leaf package forgets to add it there is no hard failure. things work as long as there isn't https or proxies (?) used.
> 
> I would expect most packages would not need networking, and if they do, it is an easy fix.

i'd rather not break things in the first place. this seems like the least desirable option to me. what is wrong with putting glib-networking into the propogatedBuildInputs of libsoup?
