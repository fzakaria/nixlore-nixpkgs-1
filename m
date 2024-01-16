From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anydesk: fix desktop file
Date: Tue, 16 Jan 2024 12:50:40 +0000
Message-ID: <281319.rc1453384477@nixpkgs.nixlore.dev>
In-Reply-To: <281319.patch.ae8abf36cfcd@nixpkgs.nixlore.dev>
References: <281319@nixpkgs.nixlore.dev> <281319.patch.ae8abf36cfcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281319#discussion_r1453384477
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/anydesk/default.nix b/pkgs/applications/networking/remote/anydesk/default.nix
> @@ -31,7 +31,7 @@ in stdenv.mkDerivation rec {
>    desktopItems = [
>      (makeDesktopItem {
>        name = "AnyDesk";
> -      exec = "${placeholder "out"}/bin/anydesk %u";

It uses the out from makeDesktopItem which was wrong
