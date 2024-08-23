From: "hansfbaier" <hansfbaier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add ngscopeclient (scopehal-apps) oscilloscope software and FFTS fast fourier transform library as a package
Date: Fri, 23 Aug 2024 03:56:31 +0000
Message-ID: <296816.rc1728219129@nixpkgs.nixlore.dev>
In-Reply-To: <296816.rc1728025584@nixpkgs.nixlore.dev>
References: <296816@nixpkgs.nixlore.dev> <296816.rc1728025584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296816#discussion_r1728219129
X-GitHub-Login: hansfbaier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/scopehal-apps/default.nix b/pkgs/applications/science/electronics/scopehal-apps/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +    "-DCURRENT_GIT_VERSION=${lib.substring 0 7 src.rev}"
> +    "-Wno-deprecated"
> +  ];
> +
> +  postInstall = ''
> +    ln -s $out/share $out/bin/
> +    mv -v $out/bin/ngscopeclient $out/bin/ngscopeclient-unwrapped
> +    makeWrapper $out/bin/ngscopeclient-unwrapped $out/bin/ngscopeclient --set LD_LIBRARY_PATH="${libraryPaths}"

If it isn't there ngscopeclient does not start up. Running nix on Arch that is. Will test again on my laptop.
