From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad-unstable: b7b64d959f -> 59575c19d8
Date: Sat, 24 Aug 2024 07:55:04 +0000
Message-ID: <335314.rc1729794060@nixpkgs.nixlore.dev>
In-Reply-To: <335314.rc1724075208@nixpkgs.nixlore.dev>
References: <335314@nixpkgs.nixlore.dev> <335314.rc1724075208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335314#discussion_r1729794060
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/base.nix b/pkgs/applications/science/electronics/kicad/base.nix
> @@ -100,6 +101,7 @@ stdenv.mkDerivation rec {
>      # https://gitlab.com/kicad/code/kicad/-/issues/17133
>      "-DCMAKE_CTEST_ARGUMENTS='--exclude-regex;qa_spice'"
>    ]
> +  ++ optional (!stable) "-DProtobuf_DIR=${protobuf}"

`let needsProtobuf` feels more correct to me. Eventually it should evolve into `let needsProtobuf = true`, and then people will realize they can remove it enitrely. Whereas, `let unstable` feels more likely to stick around forever.
