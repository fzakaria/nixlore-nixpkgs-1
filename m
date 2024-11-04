From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zls: move to by-name
Date: Mon, 04 Nov 2024 22:50:04 +0000
Message-ID: <290196.rc1828499116@nixpkgs.nixlore.dev>
In-Reply-To: <290196.rc1828445618@nixpkgs.nixlore.dev>
References: <290196@nixpkgs.nixlore.dev> <290196.rc1828445618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290196#discussion_r1828499116
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zl/zls/package.nix b/pkgs/by-name/zl/zls/package.nix
> @@ -21,9 +22,8 @@ stdenv.mkDerivation (finalAttrs: {
>      "-Dversion_data_path=${zig_0_13.src}/doc/langref.html.in"
>    ];
>  
> -  nativeBuildInputs = [
> -    zig_0_13.hook
> -  ];
> +  nativeBuildInputs = [ zig_0_13.hook ];
> +  buildInputs = [ apple-sdk_11 ];

And it looks like we will also have to wait for #353702 to be fixed.
