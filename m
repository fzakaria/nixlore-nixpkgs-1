From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.mtcnn: 0.1.1 -> 1.0.0; fix build
Date: Wed, 04 Dec 2024 12:48:00 +0000
Message-ID: <361156.rc1869432264@nixpkgs.nixlore.dev>
In-Reply-To: <361156.patch.62478f38fd57@nixpkgs.nixlore.dev>
References: <361156@nixpkgs.nixlore.dev> <361156.patch.62478f38fd57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361156#discussion_r1869432264
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mtcnn/default.nix b/pkgs/development/python-modules/mtcnn/default.nix
> @@ -2,50 +2,57 @@
> [...]
> -    opencv-python
> -    tensorflow
> -  ];
> +  dependencies =
> +    [
> +      joblib
> +      lz4
> +      tensorflow

tensorflow seems to be an optional dependency
https://github.com/ipazc/mtcnn/blob/117e9c6d1a4a740ac497f65026161658d28dab1e/setup.py#L41-L48
