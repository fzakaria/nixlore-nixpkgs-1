From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gstreamer: Add upstream patch to fix FreeBSD cross build
Date: Sun, 16 Mar 2025 12:50:37 +0000
Message-ID: <387416.rc1997583835@nixpkgs.nixlore.dev>
In-Reply-To: <387416.patch.8f4bad5411f7@nixpkgs.nixlore.dev>
References: <387416@nixpkgs.nixlore.dev> <387416.patch.8f4bad5411f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387416#discussion_r1997583835
X-GitHub-Login: jtojnar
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

It is better to do this transformation in `fetchpatch` so that we do not need to apply it to all patches.
