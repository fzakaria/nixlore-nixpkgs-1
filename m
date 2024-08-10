From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpanel: fix cross compilation, enable strictDeps
Date: Sat, 10 Aug 2024 09:55:46 +0000
Message-ID: <333563.rc1712615546@nixpkgs.nixlore.dev>
In-Reply-To: <333563.patch.ab2278add6a1@nixpkgs.nixlore.dev>
References: <333563@nixpkgs.nixlore.dev> <333563.patch.ab2278add6a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333563#discussion_r1712615546
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libpanel/default.nix b/pkgs/development/libraries/libpanel/default.nix
> @@ -41,18 +52,23 @@ stdenv.mkDerivation rec {
> [...]
> +    (lib.mesonBool "install-examples" true)
> +    (lib.mesonEnable "docs" true)
>    ];
>  
> +  postPatch = ''
> +    # generate gir even when cross compiling
> +    substituteInPlace meson.build \
> +      --replace-fail "not meson.is_cross_build() or" ""

Can you try to upstream something like https://gitlab.freedesktop.org/gstreamer/gst-plugins-bad/-/merge_requests/777?
