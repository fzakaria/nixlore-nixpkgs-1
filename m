From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipewire: fix build for FreeBSD
Date: Fri, 07 Mar 2025 11:41:08 +0000
Message-ID: <387712.rc1984920720@nixpkgs.nixlore.dev>
In-Reply-To: <387712.patch.b75c1897a029@nixpkgs.nixlore.dev>
References: <387712@nixpkgs.nixlore.dev> <387712.patch.b75c1897a029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387712#discussion_r1984920720
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
> @@ -159,41 +168,59 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      (lib.mesonEnable "docs" true)
>      (lib.mesonOption "udevrulesdir" "lib/udev/rules.d")
>      (lib.mesonEnable "installed_tests" true)
>      (lib.mesonOption "installed_test_prefix" (placeholder "installedTests"))
>      (lib.mesonOption "libjack-path" "${placeholder "jack"}/lib")
>      (lib.mesonEnable "echo-cancel-webrtc" (webrtc-audio-processings != [ ]))
> -    (lib.mesonEnable "libcamera" true)
> +    (lib.mesonEnable "libcamera" (lib.meta.availableOn stdenv.hostPlatform libcamera))

Could hoist this maybe
