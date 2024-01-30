From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgit2: Enable tests, multi-outputs
Date: Tue, 30 Jan 2024 10:24:02 +0000
Message-ID: <282524.rc1470962085@nixpkgs.nixlore.dev>
In-Reply-To: <282524.patch.de0220384c42@nixpkgs.nixlore.dev>
References: <282524@nixpkgs.nixlore.dev> <282524.patch.de0220384c42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282524#discussion_r1470962085
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgit2/default.nix b/pkgs/development/libraries/libgit2/default.nix
> @@ -46,7 +46,23 @@ stdenv.mkDerivation rec {
> [...]
> +    testArgs+=(-xrepo::template::extended_with_template_and_shared_mode)
> +
> +    ( set -x
> +      ./libgit2_tests ''${testArgs[@]}
> +    )
> +  '';
> +
> +  outputs = ["lib" "dev" "out"];

Usually we place outputs near the top after version and before src. Also some extra spaces inside the square brackets does not make it so tight and cramped.
