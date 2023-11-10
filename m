From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glaxnimate: 0.5.1 -> 0.5.4 + fix #263731
Date: Fri, 10 Nov 2023 19:48:42 +0000
Message-ID: <264387.rc1389841864@nixpkgs.nixlore.dev>
In-Reply-To: <264387.patch.62afef449867@nixpkgs.nixlore.dev>
References: <264387@nixpkgs.nixlore.dev> <264387.patch.62afef449867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264387#discussion_r1389841864
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/glaxnimate/default.nix b/pkgs/applications/video/glaxnimate/default.nix
> @@ -65,6 +66,11 @@ stdenv.mkDerivation rec {
>      python3WithLibs
>    ];
>  
> +  # Translation needs to be separately compiled
> +  # https://gitlab.com/mattbas/glaxnimate/-/issues/648
> +  postBuild = ''
> +    make translations

Perhaps you could do this using `buildFlags`, so it's included in the same make command?  That way, all the right flags would be applied.  Otherwise, the `makeFlags` and `makeFlagsArray` variables would need to be used here.
