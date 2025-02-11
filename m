From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matomo: ignore prereleases in updateScript and make src overridable
Date: Tue, 11 Feb 2025 11:40:37 +0000
Message-ID: <379069.rc1950691838@nixpkgs.nixlore.dev>
In-Reply-To: <379069.patch.37d8d3a6987a@nixpkgs.nixlore.dev>
References: <379069@nixpkgs.nixlore.dev> <379069.patch.37d8d3a6987a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379069#discussion_r1950691838
X-GitHub-Login: Ma27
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

Any reason `fetchurl` isn't overridable in the first place?
