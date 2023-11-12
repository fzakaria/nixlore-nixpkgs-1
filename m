From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaper: darwin platform
Date: Sun, 12 Nov 2023 18:12:10 +0000
Message-ID: <266834.rc1390457175@nixpkgs.nixlore.dev>
In-Reply-To: <266834.patch.f7bfb80a2410@nixpkgs.nixlore.dev>
References: <266834@nixpkgs.nixlore.dev> <266834.patch.f7bfb80a2410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266834#discussion_r1390457175
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/reaper/default.nix b/pkgs/applications/audio/reaper/default.nix
> @@ -14,14 +15,16 @@
> [...]
> -, pulseaudioSupport ? config.pulseaudio or true
> +, pulseaudioSupport ? config.pulseaudio or stdenv.isLinux
>  , libpulseaudio
>  }:
>  
>  let
> -  url_for_platform = version: arch: "https://www.reaper.fm/files/${lib.versions.major version}.x/reaper${builtins.replaceStrings ["."] [""] version}_linux_${arch}.tar.xz";
> +  url_for_platform = version: arch: if stdenv.isDarwin

Since it's universal, I assume it has `x86_64-darwin` support?
