From: "tu-maurice" <tu-maurice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pidginPackages.pidgin-sipe: fix compile error
Date: Fri, 10 Nov 2023 12:05:13 +0000
Message-ID: <266541.rc1389312352@nixpkgs.nixlore.dev>
In-Reply-To: <266541.rc1388784771@nixpkgs.nixlore.dev>
References: <266541@nixpkgs.nixlore.dev> <266541.rc1388784771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266541#discussion_r1389312352
X-GitHub-Login: tu-maurice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/sipe/default.nix b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/sipe/default.nix
> @@ -28,6 +28,9 @@ stdenv.mkDerivation rec {
>    configureFlags = [ "--without-dbus" ];
>    enableParallelBuilding = true;
>  
> +  # Ignore use of deprecated libxml2 function
> +  makeFlags = "CFLAGS=-Wno-error=deprecated-declarations";

Ack.
