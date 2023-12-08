From: "nixdrin" <nixdrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.rider: fix dotnet linking
Date: Fri, 08 Dec 2023 14:37:15 +0000
Message-ID: <272842.rc1420567679@nixpkgs.nixlore.dev>
In-Reply-To: <272842.patch.33207dd7fcb3@nixpkgs.nixlore.dev>
References: <272842@nixpkgs.nixlore.dev> <272842.patch.33207dd7fcb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272842#discussion_r1420567679
X-GitHub-Login: nixdrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
> @@ -183,12 +184,13 @@ rec {
> [...]
> -        openssl
>          libxcrypt
>          lttng-ust_2_12
>          musl
> +        openssl
> +        stdenv.cc.cc
>        ];
> +      extraLdPath = [ icu openssl ];

This feels like a regression from https://github.com/NixOS/nixpkgs/pull/257890/commits/bcdfa1884623c42ed83fe541e5a60b8ee652692c if we have to add things to the LD_LIBRARY_PATH again. Typically this suggests that some binaries are not being correctly patched.

I'm a bit confused why the `autoPatchelf` that I added back then is gone completely (even without your changes in this PR)...
