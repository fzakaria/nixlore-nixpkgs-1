From: "EBADBEEF" <EBADBEEF@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zxtune: init at r5054
Date: Sun, 12 Nov 2023 19:34:48 +0000
Message-ID: <265519.rc1390468572@nixpkgs.nixlore.dev>
In-Reply-To: <265519.rc1390448724@nixpkgs.nixlore.dev>
References: <265519@nixpkgs.nixlore.dev> <265519.rc1390448724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265519#discussion_r1390468572
X-GitHub-Login: EBADBEEF
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/zxtune/default.nix b/pkgs/applications/audio/zxtune/default.nix
> @@ -0,0 +1,129 @@
> [...]
> +  supportWayland = (!stdenv.hostPlatform.isDarwin);
> +  platformName = "linux";
> +  staticBuildInputs = [ boost zlib ]
> +    ++ lib.optional withQt (if (supportWayland) then qt5.qtwayland else qt5.qtbase);
> +in with lib;
> +stdenv.mkDerivation rec {
> +  pname = "zxtune";
> +  version = "r5054";

Done.
