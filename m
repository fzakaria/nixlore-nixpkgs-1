From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] beamPackages.mixRelease: support escript properly
Date: Mon, 05 May 2025 18:47:16 +0000
Message-ID: <404412.rc2073986592@nixpkgs.nixlore.dev>
In-Reply-To: <404412.rc2073831495@nixpkgs.nixlore.dev>
References: <404412@nixpkgs.nixlore.dev> <404412.rc2073831495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404412#discussion_r2073986592
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/mix-release.nix b/pkgs/development/beam-modules/mix-release.nix
> @@ -199,14 +203,28 @@ stdenv.mkDerivation (
>  
>          mix compile --no-deps-check ${lib.concatStringsSep " " compileFlags}
>  
> +        ${lib.optionalString (escriptBinName != null) ''
> +          mix do escript.build

I actually tested with and without on an escript mixRelease we have, and skipping the deps check was required for our project. It should be non-impacting to those that don't need it, but critical for those who will. :)
