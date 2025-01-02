From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions.git: 2.25.0pre20241101_2e5759e3 -> 2.26.0pre20250102_deb3533e
Date: Thu, 02 Jan 2025 18:06:32 +0000
Message-ID: <370305.rc1901131591@nixpkgs.nixlore.dev>
In-Reply-To: <370305.rc1901102684@nixpkgs.nixlore.dev>
References: <370305@nixpkgs.nixlore.dev> <370305.rc1901102684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370305#discussion_r1901131591
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/common.nix b/pkgs/tools/package-management/nix/common.nix
> @@ -216,6 +238,8 @@ self = stdenv.mkDerivation {
>    ] ++ lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) "PRECOMPILE_HEADERS=0"
>      ++ lib.optional (stdenv.hostPlatform.isDarwin) "PRECOMPILE_HEADERS=1";
>  
> +  mesonFlags = [ (lib.mesonBool "doc-gen" enableDocumentation) ];

Ah yes, and conditionally merging two attrsets will put it too far away. Probably ok to eat the rebuilds then.
