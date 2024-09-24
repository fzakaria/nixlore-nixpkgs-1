From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] immich: some improvements
Date: Tue, 24 Sep 2024 18:08:30 +0000
Message-ID: <344237.rc1773807092@nixpkgs.nixlore.dev>
In-Reply-To: <344237.patch.ce46c05311c4@nixpkgs.nixlore.dev>
References: <344237@nixpkgs.nixlore.dev> <344237.patch.ce46c05311c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344237#discussion_r1773807092
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich-machine-learning/package.nix b/pkgs/by-name/im/immich-machine-learning/package.nix
> @@ -1,46 +1,43 @@
> [...]
> -  src = "${src}/machine-learning";
> +  src = "${immich.src}/machine-learning";
>    pyproject = true;
>  
>    postPatch = ''
>      substituteInPlace pyproject.toml --replace-fail 'fastapi-slim' 'fastapi'
> +
> +    # AttributeError: module 'cv2' has no attribute 'Mat'

To me this smells like some issue with the way we package opencv4.
cc @philiptaron @SuperSandro2000 @mweinelt
