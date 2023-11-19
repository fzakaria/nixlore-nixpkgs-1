From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init
Date: Sun, 19 Nov 2023 09:02:20 +0000
Message-ID: <268378.rc1398359451@nixpkgs.nixlore.dev>
In-Reply-To: <268378@nixpkgs.nixlore.dev>
References: <268378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268378#discussion_r1398359451
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/comfyui/default.nix b/pkgs/applications/misc/comfyui/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +  };
> +
> +  executable = writers.writeDashBin "comfyui" ''
> +    cd $out && ${python311}/bin/python comfyui "$@"
> +  '';
> +in stdenv.mkDerivation rec {
> +  pname = "comfyui";
> +  version = "8a451234b3090db488fbee9740a5f6be2f989253";

If upstream does not have tagged releases the version should be called `unstable-yyyy-mm-dd`, where the yyy-mm-dd is the date of the commit you checked out.
