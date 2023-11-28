From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tribler: 7.11.0 -> 7.13.0
Date: Tue, 28 Nov 2023 17:26:20 +0000
Message-ID: <270350.rc1408130185@nixpkgs.nixlore.dev>
In-Reply-To: <270350.patch.fbd57b432478@nixpkgs.nixlore.dev>
References: <270350@nixpkgs.nixlore.dev> <270350.patch.fbd57b432478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270350#discussion_r1408130185
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/tribler/default.nix b/pkgs/applications/networking/p2p/tribler/default.nix
> @@ -31,38 +35,49 @@ stdenv.mkDerivation rec {
> [...]
>      service-identity
> -    twisted
>      yappi
> -    pydantic
> -    anyio
> +    yarl
> +    bitarray
> +    (pyipv8.overrideAttrs (p: rec {

Why are you packaging a different version than `tribbler` requires?
(I'm assuming tribbler requires exactly this version of “PyIPv8.”)
