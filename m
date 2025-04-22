From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `prismlauncher`: segfault on launch
Date: Tue, 22 Apr 2025 07:07:59 +0000
Message-ID: <399800.c2820296679@nixpkgs.nixlore.dev>
In-Reply-To: <399800@nixpkgs.nixlore.dev>
References: <399800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399800#issuecomment-2820296679
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Running into the same issue Cannot mix incompatible Qt library (6.8.2) with this library (6.9.0) [1] 61083 IOT instruction (core dumped) prismlauncher
> 
> on github:NixOS/nixpkgs/ebe4301cbd8f81c4f8d3244b3632338bbeb6d49c

`nix run github:NixOS/nixpkgs/ebe4301cbd8f81c4f8d3244b3632338bbeb6d49c#prismlauncher` works for me.

However that error message helps a lot, probably you are trying to mix channels, for example building your system from stable, but using prismlauncher from unstable. Unfortunately that doesn't work well with Qt on NixOS.

Same posts with this qt error:
- https://discourse.nixos.org/t/cannot-mix-incompatible-qt-library/31313
- https://github.com/NixOS/nixpkgs/issues/30551

The strange thing is my system is on `nixos-unstable` and prismlauncher works for me from different channels, like `nixos-24.11`, `nixos-23.11` and `nixos-22.11`. What desktop environment are you using? I suspect running KDE Plasma has to do something with this error, works for me on a window manager.
