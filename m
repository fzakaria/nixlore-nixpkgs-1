From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glide-media-player: init at 0.6.1
Date: Fri, 22 Dec 2023 16:48:38 +0000
Message-ID: <275391.rc1435215061@nixpkgs.nixlore.dev>
In-Reply-To: <275391.rc1435204512@nixpkgs.nixlore.dev>
References: <275391@nixpkgs.nixlore.dev> <275391.rc1435204512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275391#discussion_r1435215061
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glide-media-player/package.nix b/pkgs/by-name/gl/glide-media-player/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +    gst_all_1.gstreamer
> +    gst_all_1.gst-plugins-base
> +    gst_all_1.gst-plugins-bad
> +    gst_all_1.gst-plugins-good
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    darwin.apple_sdk_11_0.frameworks.IOKit
> +  ];
> +

This should probably use patchelf.
