From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] livekit-libwebrtc: fix builds on darwin
Date: Wed, 25 Dec 2024 23:54:54 +0000
Message-ID: <368147.rc1897509048@nixpkgs.nixlore.dev>
In-Reply-To: <368147.rc1897497183@nixpkgs.nixlore.dev>
References: <368147@nixpkgs.nixlore.dev> <368147.rc1897497183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368147#discussion_r1897509048
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/livekit-libwebrtc/package.nix b/pkgs/by-name/li/livekit-libwebrtc/package.nix
> @@ -78,30 +78,34 @@ stdenv.mkDerivation {
> [...]
> +      (fetchpatch {
> +        url = "https://github.com/zed-industries/webrtc/commit/08f7a701a2eda6407670508fc2154257a3c90308.patch";
> +        hash = "sha256-oWYZLwqjRSHDt92MqsxsoBSMyZKj1ubNbOXZRbPpbEw=";
> +      })
> +      # Required for dynamically linking to ffmpeg libraries and exposing symbols
> +      ./0001-shared-libraries.patch
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [

Let's keep it like this for now.
