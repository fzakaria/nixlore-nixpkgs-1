From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: `"${pkg}/bin/${pkg.meta.mainProgram}"` -> `"${lib.getExe pkg}"`
Date: Mon, 10 Jun 2024 04:41:04 +0000
Message-ID: <318290.rc1632570202@nixpkgs.nixlore.dev>
In-Reply-To: <318290.rc1632059312@nixpkgs.nixlore.dev>
References: <318290@nixpkgs.nixlore.dev> <318290.rc1632059312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318290#discussion_r1632570202
X-GitHub-Login: eclairevoyant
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

I'm leaning towards new PR, since we already have some instances of `"${...}"` in nixpkgs that can be cleaned up at the same time, and we should be careful to only change those examples outside of an indented string where we don't rely implicitly on the path -> string coercion.

Besides, I think this PR is quite large to review as is
