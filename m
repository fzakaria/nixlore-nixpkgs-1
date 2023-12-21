From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] melos: init at 3.4.0
Date: Thu, 21 Dec 2023 23:21:29 +0000
Message-ID: <275806.rc1434585825@nixpkgs.nixlore.dev>
In-Reply-To: <275806@nixpkgs.nixlore.dev>
References: <275806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275806#discussion_r1434585825
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/melos/default.nix b/pkgs/development/tools/misc/melos/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    mainProgram = "melos";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ eymeric ];
> +  };
> +
> +  # hard code the path to the melos templates
> +  preBuild = ''
> +    substituteInPlace lib/src/common/utils.dart --replace final\ melosPackageFileUri\ =\ await\ Isolate.resolvePackageUri\(melosPackageUri\)\; return\ \"$out\"\;

I did not find any method to get it working through a patch.
