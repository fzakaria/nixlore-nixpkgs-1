From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Add YourKit-JavaProfiler
Date: Sun, 31 Dec 2023 11:01:54 +0000
Message-ID: <277811.rc1438864836@nixpkgs.nixlore.dev>
In-Reply-To: <277811.patch.9b6920dedf22@nixpkgs.nixlore.dev>
References: <277811@nixpkgs.nixlore.dev> <277811.patch.9b6920dedf22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277811#discussion_r1438864836
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/yourkit-java/default.nix b/pkgs/development/tools/yourkit-java/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  arch = if stdenv.targetPlatform.system == "x86_64-linux"
> +         then "x64"
> +         else if stdenv.targetPlatform.system == "aarch64-linux"
> +         then "arm64"
> +         else throw "Unsupported system";
> +in
> +stdenv.mkDerivation rec {
> +  pname = "YourKit-JavaProfiler";

Should this match the name of the derivation instead, that is be `yourkit-java` instead?
