From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picard: add libsForQt5.kio to propogatedBuildInputs
Date: Sun, 08 Dec 2024 09:58:35 +0000
Message-ID: <362949.c2525567718@nixpkgs.nixlore.dev>
In-Reply-To: <362949@nixpkgs.nixlore.dev>
References: <362949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362949#issuecomment-2525567718
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey I'm sorry but I can't reproduce the said issue on my setup. I tried both with NixOS-wsl and on GNOME on a regular NixOS. I know that GNOME's NixOS modules add several environment variables to the whole desktop session which resides in impurities and non-reproducible issues like this. If I understand correctly, it is pretty rare to use Dolphin & Hyperland together? Usually Dolphin is used along with full KDE environment. There are many impure `environment.sessionVariables` in `nixos/modules/services/desktop-managers/plasma6.nix` that maybe you should try to imitate.

In general, I think that what you experience with Picard you'd experience with every Qt based application that doesn't add `libsForQt5.kio` to it's inputs, and that the proper solution would be to introduce a `programs.dolphin.enable` option that will add such environment variables to the desktop session..

I think I once saw an issue about general impurities in NixOS modules of Desktop environments, but I can't find it now.
