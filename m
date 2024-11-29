From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] parca-agent: init at 0.35.0
Date: Fri, 29 Nov 2024 15:52:48 +0000
Message-ID: <360132.rc1863714512@nixpkgs.nixlore.dev>
In-Reply-To: <360132.rc1863710410@nixpkgs.nixlore.dev>
References: <360132@nixpkgs.nixlore.dev> <360132.rc1863710410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360132#discussion_r1863714512
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/parca-agent/package.nix b/pkgs/by-name/pa/parca-agent/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    "-X=main.commit=${src.rev}"
> +    "-extldflags=-static"
> +  ];
> +
> +  tags = [
> +    "osusergo"
> +    "netgo"
> +  ];

Go build tags that need to be specified: https://nixos.org/manual/nixpkgs/stable/#var-go-tags

Background on the `netgo` tag here: https://pkg.go.dev/net#hdr-Name_Resolution, and the `osusergo` tag here: https://pkg.go.dev/os/user#pkg-overview

Specified in the upstream Makefile: https://github.com/parca-dev/parca-agent/blob/d59ef5c9bf21d7b422071c16ae83e01bb5fbcf2b/Makefile#L17
