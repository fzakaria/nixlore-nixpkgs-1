From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gstreamer: Add upstream patch to fix FreeBSD cross build
Date: Wed, 19 Mar 2025 07:02:16 +0000
Message-ID: <387416.rc2002560299@nixpkgs.nixlore.dev>
In-Reply-To: <387416.rc1997583835@nixpkgs.nixlore.dev>
References: <387416@nixpkgs.nixlore.dev> <387416.rc1997583835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387416#discussion_r2002560299
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/core/default.nix b/pkgs/development/libraries/gstreamer/core/default.nix
> @@ -108,6 +109,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  patches = [
> +    (fetchpatch {
> +      name = "c-args.patch";
> +      url = "https://gitlab.freedesktop.org/gstreamer/gstreamer/-/commit/9c0fbfd2eb3ae7a88099db86b7e21c2e7e5c8909.patch";
> +      hash = "sha256-miHJ1Iq1Q0xmClf5laTRNwBTqGq4bgT1YTZLdPejq4E=";
> +    })
> +  ];
> +  patchFlags = "-p3";

I am fairly sure -p3 is a desired flag since it is required to apply any patch meant for the upstream source repository.
