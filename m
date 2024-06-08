From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: `"${pkg}/bin/${pkg.meta.mainProgram}"` -> `"${lib.getExe pkg}"`
Date: Sat, 08 Jun 2024 22:41:17 +0000
Message-ID: <318290.rc1632125877@nixpkgs.nixlore.dev>
In-Reply-To: <318290.rc1632059312@nixpkgs.nixlore.dev>
References: <318290@nixpkgs.nixlore.dev> <318290.rc1632059312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318290#discussion_r1632125877
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/aaxtomp3/default.nix b/pkgs/applications/audio/aaxtomp3/default.nix
> @@ -45,7 +45,7 @@ resholve.mkDerivation rec {
>        "bin/aaxtomp3"
>        "bin/interactiveaaxtomp3"
>      ];
> -    interpreter = "${bash}/bin/bash";
> +    interpreter = "${lib.getExe bash}";

An LSP mage would be cool now!

Or a mere regex-replace...
