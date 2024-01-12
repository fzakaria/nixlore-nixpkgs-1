From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackage_10_0.cudatoolkit: fix build
Date: Fri, 12 Jan 2024 17:07:01 +0000
Message-ID: <278828.rc1450716197@nixpkgs.nixlore.dev>
In-Reply-To: <278828.rc1447682350@nixpkgs.nixlore.dev>
References: <278828@nixpkgs.nixlore.dev> <278828.rc1447682350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278828#discussion_r1450716197
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/cudatoolkit/default.nix b/pkgs/development/cuda-modules/cudatoolkit/default.nix
> @@ -180,10 +180,17 @@ backendStdenv.mkDerivation rec {
> [...]
> +    "libavcodec.so.53"
> +    "libavformat.so.54"
> +    "libavformat.so.53"
>    ];
>  
>    preFixup =
> -    if lib.versionOlder version "11" then
> +    if (lib.versionAtLeast version "10.1" && lib.versionOlder version "11") then

oh yea, fair enough. Either way, going into the `if` block hard fails, the else block doesnt...
