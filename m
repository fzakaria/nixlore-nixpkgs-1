From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: disable webrtc-audio-processing if unavailable
Date: Tue, 10 Sep 2024 08:04:35 +0000
Message-ID: <339012.rc1751466831@nixpkgs.nixlore.dev>
In-Reply-To: <339012.patch.437364b43456@nixpkgs.nixlore.dev>
References: <339012@nixpkgs.nixlore.dev> <339012.patch.437364b43456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339012#discussion_r1751466831
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
> @@ -121,7 +129,7 @@ stdenv.mkDerivation(finalAttrs: {
>      readline
>      sbc
>    ] ++ (if enableSystemd then [ systemd ] else [ udev ])
> -  ++ (if lib.meta.availableOn stdenv.hostPlatform webrtc-audio-processing_1 then [ webrtc-audio-processing_1 ] else [ webrtc-audio-processing ])
> +  ++ lib.filter (x: x != null) [ webrtc-audio-processing' ]

```suggestion
  ++ lib.take 1 webrtc-audio-processing'
```
