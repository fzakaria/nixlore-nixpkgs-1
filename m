From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ustreamer: add janus-gateway webrtc support
Date: Sat, 15 Jun 2024 13:32:21 +0000
Message-ID: <319901.rc1641166542@nixpkgs.nixlore.dev>
In-Reply-To: <319901.patch.1c107769c7b2@nixpkgs.nixlore.dev>
References: <319901@nixpkgs.nixlore.dev> <319901.patch.1c107769c7b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319901#discussion_r1641166542
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/ustreamer/default.nix b/pkgs/applications/video/ustreamer/default.nix
> @@ -1,5 +1,26 @@
> [...]
> +, alsa-lib
> +, speex
> +, jansson
> +, libopus
> +, withJanus ? true
> +}:
> +let
> +  patchedJanus = runCommand "janus-gateway-ustreamer-patched" {} ''

I don't think hack is necessary, might as well be achieved with some CFLAGS.
