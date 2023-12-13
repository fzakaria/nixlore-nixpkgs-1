From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfcpu: 0.5.0 -> 0.6.0
Date: Wed, 13 Dec 2023 08:04:47 +0000
Message-ID: <273438.rc1424981192@nixpkgs.nixlore.dev>
In-Reply-To: <273438.rc1422450315@nixpkgs.nixlore.dev>
References: <273438@nixpkgs.nixlore.dev> <273438.rc1422450315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273438#discussion_r1424981192
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/pdfcpu/default.nix b/pkgs/applications/graphics/pdfcpu/default.nix
> @@ -2,16 +2,36 @@
> [...]
> +    "-X main.version=v${version}"
> +  ];
> +
> +  # ldflags based on metadata from git and source
> +  preBuild = ''
> +    ldflags+=" -X main.commit=$(cat COMMIT)"
> +    ldflags+=" -X main.date=$(cat SOURCE_DATE_EPOCH)"
> +  '';

@doronbehar [upstream "requires"](https://github.com/pdfcpu/pdfcpu/pull/752#issuecomment-1852893068) the commit to be identical on every platform and  finds that the [proposed PR](https://github.com/pdfcpu/pdfcpu/pull/752) does not serve the intention of the project.

The options I see are:
1. This package builds pdfcpu from git setting `leaveDotGit = true`, which is much less desirable from a nixpkgs maintainers point of view
2. Introduce a `commit` variable that needs to manually be updated along with `version` and `hash` accepting breaking compatibility with [nix-update](http://github.com/Mic92/nix-update), which I find is the best compromise, given the current options
3. Ignore the upstream "requirement" and set commit to `${version}`, which is much less desirable from a pdfcpu point of view
4. Do not update pdfcpu to 0.6.0, which is much less desirable from a nixpkgs users point of view

What other options did I miss?

What is your preferred path forward?
