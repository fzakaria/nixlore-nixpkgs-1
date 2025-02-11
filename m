From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matomo: ignore prereleases in updateScript and make src overridable
Date: Tue, 11 Feb 2025 11:43:04 +0000
Message-ID: <379069.rc1950695011@nixpkgs.nixlore.dev>
In-Reply-To: <379069.rc1950691838@nixpkgs.nixlore.dev>
References: <379069@nixpkgs.nixlore.dev> <379069.rc1950691838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379069#discussion_r1950695011
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matomo/package.nix b/pkgs/by-name/ma/matomo/package.nix
> @@ -7,12 +7,14 @@
>    nixosTests,
>    nix-update-script,
>  }:
> -
> +let
> +  fetchurl' = lib.makeOverridable fetchurl;

There is a pending PR in https://github.com/NixOS/nixpkgs/pull/158018
