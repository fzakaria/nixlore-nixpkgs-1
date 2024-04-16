From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] electron: Add libnotify, pipewire, and several other runtime dependencies to RPATH; fixes desktop notifications and screenshare
Date: Tue, 16 Apr 2024 11:55:28 +0000
Message-ID: <303590.rc1567229286@nixpkgs.nixlore.dev>
In-Reply-To: <303590.patch.92a452733de4@nixpkgs.nixlore.dev>
References: <303590@nixpkgs.nixlore.dev> <303590.patch.92a452733de4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303590#discussion_r1567229286
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/electron/common.nix b/pkgs/development/tools/electron/common.nix
> @@ -190,6 +190,19 @@ in (chromium.override { upstream-info = info.chromium; }).mkDerivation (base: {
>      runHook postInstall
>    '';
>  
> +  postFixup =

This wipes out chromium's `postFixup` phase, which we are overriding here.
