From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radare2: fix on Darwin after update in #301660 (thanks @reckenrode)
Date: Sat, 06 Apr 2024 21:01:32 +0000
Message-ID: <302111.rc1554713808@nixpkgs.nixlore.dev>
In-Reply-To: <302111.patch.e2ae00c7d554@nixpkgs.nixlore.dev>
References: <302111@nixpkgs.nixlore.dev> <302111.patch.e2ae00c7d554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302111#discussion_r1554713808
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/radare2/default.nix b/pkgs/development/tools/analysis/radare2/default.nix
> @@ -79,6 +79,12 @@ stdenv.mkDerivation rec {
>     "-Dr2_gittap=${version}"
>    ];
>  
> +  # TODO: remove when upstream fixes the issue
> +  # https://github.com/radareorg/radare2/issues/22793
> +  NIX_CFLAGS_COMPILE = lib.optionals stdenv.isDarwin [
> +     "-DTHREAD_CONVERT_THREAD_STATE_TO_SELF=1"
> +  ];

I think `NIX_CFLAGS_COMPILE` should be a string:
```suggestion
  env.NIX_CFLAGS_COMPILE = toString (lib.optionals stdenv.isDarwin [
     "-DTHREAD_CONVERT_THREAD_STATE_TO_SELF=1"
  ]);
```
