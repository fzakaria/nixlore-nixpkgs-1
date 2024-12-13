From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openbao: init at 2.0.3
Date: Fri, 13 Dec 2024 08:38:04 +0000
Message-ID: <354366.rc1883559301@nixpkgs.nixlore.dev>
In-Reply-To: <354366.patch.ad2e433d0a00@nixpkgs.nixlore.dev>
References: <354366@nixpkgs.nixlore.dev> <354366.patch.ad2e433d0a00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354366#discussion_r1883559301
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openbao/package.nix b/pkgs/by-name/op/openbao/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    "-w"
> +    "-X github.com/openbao/openbao/version.GitCommit=${src.rev}"
> +    "-X github.com/openbao/openbao/version.fullVersion=${version}"
> +  ];
> +
> +  postInstall = ''
> +    mv $out/bin/openbao $out/bin/bao
> +  '';

Seems like this happens here in the upstream build:

https://github.com/openbao/openbao/blob/c3173a055a6ebcb5a2912daf4d58620eac2ba001/scripts/build.sh#L44-L49

Should we just add `-o bin/bao` to ldflags instead? Not sure if that works.

In any case referencing that build process via comment would be good to explain this.
