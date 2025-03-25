From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-good: fix build for musl
Date: Tue, 25 Mar 2025 11:01:02 +0000
Message-ID: <393037.rc2011848290@nixpkgs.nixlore.dev>
In-Reply-To: <393037.patch.29f10fbcea65@nixpkgs.nixlore.dev>
References: <393037@nixpkgs.nixlore.dev> <393037.patch.29f10fbcea65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393037#discussion_r2011848290
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/good/default.nix b/pkgs/development/libraries/gstreamer/good/default.nix
> @@ -74,6 +75,13 @@ stdenv.mkDerivation rec {
>      (replaceVars ./souploader.diff {
>        nixLibSoup3Path = "${lib.getLib libsoup_3}/lib";
>      })
> +
> +    (fetchpatch {
> +      name = "musl.patch";
> +      url = "https://gitlab.freedesktop.org/gstreamer/gstreamer/-/commit/dd1fc2b7931f5789815e17dda2ef7c31b9fba563.patch";
> +      stripLen = 2;

Surprised this is enough without `extraPrefix = "";` to add `a/` and `b/` prefixes.
