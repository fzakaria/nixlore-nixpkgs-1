From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] premake5: fix build on Darwin and aarch64 (linux & darwin)
Date: Mon, 05 May 2025 02:24:52 +0000
Message-ID: <403805.rc2072784182@nixpkgs.nixlore.dev>
In-Reply-To: <403805.rc2072770569@nixpkgs.nixlore.dev>
References: <403805@nixpkgs.nixlore.dev> <403805.rc2072770569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403805#discussion_r2072784182
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/premake/5.nix b/pkgs/development/tools/misc/premake/5.nix
> @@ -10,49 +10,58 @@
> [...]
>      ];
>  
> -  patches = [ ./no-curl-ca.patch ];
> +  # patches = [ ./no-curl-ca.patch ];
>    postPatch =
>      ''
>        substituteInPlace contrib/curl/premake5.lua \
> -        --replace "ca = nil" "ca = '${cacert}/etc/ssl/certs/ca-bundle.crt'"

See previous note. `${cacert}` changes whenever the `cacert` package is rebuilt.

Other than that, I agree with you. This PR started as an effort to fix a Hydra error and I decided to see if we could get a version upgrade in. Not sure it's worth significant extra effort.
