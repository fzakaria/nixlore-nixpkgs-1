From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cosmic-comp: optional XWayland and Systemd
Date: Tue, 23 Jan 2024 10:31:14 +0000
Message-ID: <282410.rc1463057198@nixpkgs.nixlore.dev>
In-Reply-To: <282410.patch.55d718922107@nixpkgs.nixlore.dev>
References: <282410@nixpkgs.nixlore.dev> <282410.patch.55d718922107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282410#discussion_r1463057198
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-comp/package.nix b/pkgs/by-name/co/cosmic-comp/package.nix
> @@ -41,7 +45,19 @@ rustPlatform.buildRustPackage {
>    separateDebugInfo = true;
>  
>    nativeBuildInputs = [ makeBinaryWrapper pkg-config ];
> -  buildInputs = [ libglvnd libinput libxkbcommon mesa seatd udev wayland ];
> +  buildInputs =
> +    [

This is very unusual style for Nixpkgs.  Usually it'd be `buildInputs = [`.
