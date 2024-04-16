From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bats: 1.10.0 -> 1.11.0, resholve: fix related test breakage
Date: Tue, 16 Apr 2024 20:45:25 +0000
Message-ID: <303883.rc1567922562@nixpkgs.nixlore.dev>
In-Reply-To: <303883.patch.1f9a9252a7f2@nixpkgs.nixlore.dev>
References: <303883@nixpkgs.nixlore.dev> <303883.patch.1f9a9252a7f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303883#discussion_r1567922562
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/bats/default.nix b/pkgs/development/interpreters/bats/default.nix
> @@ -18,17 +18,22 @@
> [...]
> +  version = "1.11.0";
>  
>    src = fetchFromGitHub {
>      owner = "bats-core";
>      repo = "bats-core";
>      rev = "v${version}";
> -    sha256 = "sha256-gy4dyoKRlf2WFmH1/mSNwhVR3df92BgpT4TjTpV4FyQ=";
> +    sha256 = "sha256-goHIhbBoCf1eb1N8xIHdVvAURofvLDgEDXofhDHrr7Y=";

Prefer `hash = ...` to `sha256 = ...` Both currently work, but the former will make it easier if the algorithm ever needs to change.

Since there could be different hashing algorithms in use, this make sense.

More info: https://nixos.org/manual/nixpkgs/stable/#fetchurl

> Nixpkgs contributors are currently recommended to use hash.
