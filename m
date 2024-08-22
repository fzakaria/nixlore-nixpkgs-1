From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add ngscopeclient (scopehal-apps) oscilloscope software and FFTS fast fourier transform library as a package
Date: Thu, 22 Aug 2024 23:06:54 +0000
Message-ID: <296816.rc1728025365@nixpkgs.nixlore.dev>
In-Reply-To: <296816.patch.c48c8c52dc84@nixpkgs.nixlore.dev>
References: <296816@nixpkgs.nixlore.dev> <296816.patch.c48c8c52dc84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296816#discussion_r1728025365
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/scopehal-apps/default.nix b/pkgs/applications/science/electronics/scopehal-apps/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +
> +  cmakeFlags = [
> +    "-DCURRENT_GIT_VERSION=${lib.substring 0 7 src.rev}"
> +    "-Wno-deprecated"
> +  ];
> +
> +  postInstall = ''
> +    ln -s $out/share $out/bin/

There must be a better way.
