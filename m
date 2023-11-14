From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blender: 3.6.5 -> 4.0.1
Date: Tue, 14 Nov 2023 18:54:57 +0000
Message-ID: <267511.rc1393103479@nixpkgs.nixlore.dev>
In-Reply-To: <267511.patch.10ca49d1267d@nixpkgs.nixlore.dev>
References: <267511@nixpkgs.nixlore.dev> <267511.patch.10ca49d1267d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267511#discussion_r1393103479
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -30,15 +30,19 @@ let
>      url = "https://developer.download.nvidia.com/redist/optix/v7.3/OptiX-7.3.0-Include.zip";
>      sha256 = "0max1j4822mchj0xpz9lqzh91zkmvsn4py0r174cvqfz8z8ykjk8";
>    };
> +  libdecor' = libdecor.overrideAttrs (old: {
> +    # Blender uses private APIs, need to patch to expose them
> +    patches = (old.patches or [ ]) ++ [ ./libdecor.patch ];
> +  });

Perhaps there is a better solution to Blender using APIs not in the header?
