From: "ern775" <ern775@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nero-umu: init at 1.1.1
Date: Wed, 18 Jun 2025 09:38:06 +0000
Message-ID: <417756.rc2154147124@nixpkgs.nixlore.dev>
In-Reply-To: <417756.rc2154096518@nixpkgs.nixlore.dev>
References: <417756@nixpkgs.nixlore.dev> <417756.rc2154096518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417756#discussion_r2154147124
X-GitHub-Login: ern775
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nero-umu/nero-binary.patch b/pkgs/by-name/ne/nero-umu/nero-binary.patch
> @@ -0,0 +1,47 @@
> +--- a/src/nerofs.cpp
> ++++ b/src/nerofs.cpp
> +@@ -175,7 +175,7 @@
> + {
> +     // TODO: this is for flexibility in sandboxed environments(?)
> +     // idk what the "good" path should be for Flatpak, so...
> +-    if(QDir("/usr/bin").exists("icoextract")) {
> ++    if(QFile::exists("/usr/bin/icoextract")) {

Do you know what would be the nix appropriate way to do this? The source code has checks for `/usr/bin` and wouldn't work with nix otherwise.
