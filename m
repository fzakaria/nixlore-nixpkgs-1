From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] composefs: 1.0.4 -> 1.0.5
Date: Mon, 16 Sep 2024 16:52:14 +0000
Message-ID: <335383.rc1761501539@nixpkgs.nixlore.dev>
In-Reply-To: <335383.rc1742657084@nixpkgs.nixlore.dev>
References: <335383@nixpkgs.nixlore.dev> <335383.rc1742657084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335383#discussion_r1761501539
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/composefs/package.nix b/pkgs/by-name/co/composefs/package.nix
> @@ -25,43 +25,28 @@
> [...]
> -      url = "https://github.com/containers/composefs/commit/f7465b3a57935d96451b392b07aa3a1dafb56e7b.patch";
> -      hash = "sha256-OO3IfqLf3dQGjEgKx3Bo630KALmLAWwgdACuyZm2Ujc=";
> -    })
> -  ];
> -
>    postPatch = lib.optionalString installExperimentalTools ''
> -    sed -i "s/noinst_PROGRAMS +\?=/bin_PROGRAMS +=/g" tools/Makefile.am
> +    sed -i "s/install : false/install : true/g" tools/meson.build

Applied in https://github.com/NixOS/nixpkgs/pull/342351
