From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radiotray-ng: add libsoup_3 and glib-networking; fix runtime
Date: Thu, 07 Dec 2023 04:10:28 +0000
Message-ID: <271975.rc1418307002@nixpkgs.nixlore.dev>
In-Reply-To: <271975.rc1418238318@nixpkgs.nixlore.dev>
References: <271975@nixpkgs.nixlore.dev> <271975.rc1418238318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271975#discussion_r1418307002
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/radiotray-ng/default.nix b/pkgs/applications/audio/radiotray-ng/default.nix
> @@ -17,7 +17,9 @@
>  , libxdg_basedir
>  , wxGTK
>  # GStreamer
> +, glib-networking

hmm, i guess none of the channels i tested required https support. added glib-networking to the build inputs and verified that it is now in the `GIO_EXTRA_MODULES` env var for the wrapper script. thanks for the catch!
