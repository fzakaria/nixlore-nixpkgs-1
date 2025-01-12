From: "apraga" <apraga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] multiqc: init at 1.26
Date: Sun, 12 Jan 2025 22:18:13 +0000
Message-ID: <372510.rc1912550424@nixpkgs.nixlore.dev>
In-Reply-To: <372510.rc1912526703@nixpkgs.nixlore.dev>
References: <372510@nixpkgs.nixlore.dev> <372510.rc1912526703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372510#discussion_r1912550424
X-GitHub-Login: apraga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/multiqc/package.nix b/pkgs/by-name/mu/multiqc/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +    })
> +  ];
> +
> +  sourceRoot = pname;
> +
> +  postPatch = ''
> +    substituteInPlace multiqc/plots/plotly/plot.py \
> +      --replace-fail '"'ps'"' '"'${procps}/bin/ps'"'

Upstream uses `subprocess.run()` with `ps aux` , and the executable. I've added a comment.
