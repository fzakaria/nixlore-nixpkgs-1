From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-good: dlopen libsoup_3 with an absolute path
Date: Wed, 27 Dec 2023 17:44:00 +0000
Message-ID: <276408.rc1437175441@nixpkgs.nixlore.dev>
In-Reply-To: <276408.rc1436159734@nixpkgs.nixlore.dev>
References: <276408@nixpkgs.nixlore.dev> <276408.rc1436159734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276408#discussion_r1437175441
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

> i'd rather not break things in the first place. this seems like the least desirable option to me. what is wrong with putting glib-networking into the propogatedBuildInputs of libsoup?

while waiting for an answer to this i'll take a guess. the desire to minimize the closure size is greater than the desire to make it easy to produce a working package when using libsoup.

i sampled 70 leaf packages yesterday that directly included gst-plugins-good. 17% of them were some sort music program with capacity for streaming -- none of them worked though 2 required accounts so they could've worked. some crashed on launch. ones that linked directly with libsoup did not get glib-networking. I fixed one,
https://github.com/NixOS/nixpkgs/pull/276960

the rest i thought would be just as good removed from nixpkgs rather than spending any time on.
