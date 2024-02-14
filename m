From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-23.11] envoy: 1.27.1 -> 1.27.3
Date: Wed, 14 Feb 2024 19:33:05 +0000
Message-ID: <288850.rc1489966515@nixpkgs.nixlore.dev>
In-Reply-To: <288850.patch.bab5670c697a@nixpkgs.nixlore.dev>
References: <288850@nixpkgs.nixlore.dev> <288850.patch.bab5670c697a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288850#discussion_r1489966515
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/envoy/default.nix b/pkgs/servers/http/envoy/default.nix
> @@ -62,6 +69,12 @@ buildBazelPackage rec {
>  
>      # use system C/C++ tools
>      ./0003-nixpkgs-use-system-C-C-toolchains.patch
> +
> +    # bump proxy-wasm-cpp-host until > 1.27.3/1.28.0
> +    (fetchpatch {
> +      url = "https://github.com/envoyproxy/envoy/pull/31451.patch";

Hmm, I just noticed this. Usually PR patches are a bad idea because they're not necessarily stable, but given *waves at envoy and bazel* all this it probably isn't that big a deal.
