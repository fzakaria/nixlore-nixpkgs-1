From: "GoogleBot42" <GoogleBot42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xone: 0.3 -> 0.3-unstable-2024-03-16
Date: Sun, 17 Mar 2024 00:08:54 +0000
Message-ID: <296470.rc1527367821@nixpkgs.nixlore.dev>
In-Reply-To: <296470.rc1527315516@nixpkgs.nixlore.dev>
References: <296470@nixpkgs.nixlore.dev> <296470.rc1527315516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296470#discussion_r1527367821
X-GitHub-Login: GoogleBot42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/xone/default.nix b/pkgs/os-specific/linux/xone/default.nix
> @@ -1,27 +1,18 @@
> [...]
> -      url = "https://github.com/medusalix/xone/commit/bbf0dcc484c3f5611f4e375da43e0e0ef08f3d18.patch";
> -      hash = "sha256-A2OzRRk4XT++rS6k6EIyiPy/LJptvVRUxoP7CIGrPWU=";
> -    })
> -  ];
> -
>    setSourceRoot = ''
> -    export sourceRoot=$(pwd)/${src.name}
> +    export sourceRoot=$(pwd)/${finalAttrs.src.name}

Doing a quick search for instances of `setSourceRoot =` I see both methods.  So it indeed appears unnecessary but the export slips in from time to time.
