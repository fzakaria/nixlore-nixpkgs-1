From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ffmpeg: add avs2/3 options
Date: Wed, 30 Oct 2024 08:10:49 +0000
Message-ID: <337010.rc1822077581@nixpkgs.nixlore.dev>
In-Reply-To: <337010.rc1796214723@nixpkgs.nixlore.dev>
References: <337010@nixpkgs.nixlore.dev> <337010.rc1796214723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337010#discussion_r1822077581
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/davs2/package.nix b/pkgs/by-name/da/davs2/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    owner = "pkuvcl";
> +    repo = "davs2";
> +    rev = "refs/tags/${finalAttrs.version}";
> +    hash = "sha256-SUY3arrVsFecMcbpmQP0+4rtcSRfQc6pzxZDcEuMWPU=";
> +  };
> +
> +  preConfigure = ''
> +    ./version.sh

Well, it instantly nukes reproducibility with: BUILD_TIME=`date "+%Y-%m-%d %H:%M:%S"`
Other than that it basically embed version information in `version.h`
