From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reSnap: init at 2.5.2
Date: Thu, 22 Aug 2024 13:47:10 +0000
Message-ID: <334700.rc1727095643@nixpkgs.nixlore.dev>
In-Reply-To: <334700.rc1726747280@nixpkgs.nixlore.dev>
References: <334700@nixpkgs.nixlore.dev> <334700.rc1726747280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334700#discussion_r1727095643
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/resnap/package.nix b/pkgs/by-name/re/resnap/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  ffmpeg,
> +  feh,
> +  imagemagick_light,
> +  lz4,
> +  fetchFromGitHub,
> +}:
> +let
> +  name = "reSnap";

writeShellApplication has no `pname` attribute. You'd want to do this with `stdenv.mkDerivation`
