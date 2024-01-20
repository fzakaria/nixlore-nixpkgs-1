From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastcap: init at 2.0
Date: Sat, 20 Jan 2024 16:51:53 +0000
Message-ID: <282133.rc1460544279@nixpkgs.nixlore.dev>
In-Reply-To: <282133.patch.f948faf059f1@nixpkgs.nixlore.dev>
References: <282133@nixpkgs.nixlore.dev> <282133.patch.f948faf059f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282133#discussion_r1460544279
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fastcap/package.nix b/pkgs/by-name/fa/fastcap/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +    "SHELL=sh"
> +    "all"
> +  ];
> +
> +  postBuild = ''
> +    make manual
> +    pushd doc
> +    find -name '*.dvi' -exec dvipdf {} \;

This seems to spit some warnings about missing fonts `Times-Roman`, `Symbol`, `Times-Roman`. Since these are just warnings and it generates successfully with computer modern, I'll leave it up to you if you'd like to include the fonts or not.
