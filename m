From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kasmvnc: init at 1.3.3
Date: Wed, 11 Dec 2024 00:58:51 +0000
Message-ID: <363943.rc1879157242@nixpkgs.nixlore.dev>
In-Reply-To: <363943.patch.3dbca606e7eb@nixpkgs.nixlore.dev>
References: <363943@nixpkgs.nixlore.dev> <363943.patch.3dbca606e7eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363943#discussion_r1879157242
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kasmvnc/package.nix b/pkgs/by-name/ka/kasmvnc/package.nix
> @@ -0,0 +1,126 @@
> [...]
> +in
> +stdenv.mkDerivation rec {
> +  pname = "kasmvnc";
> +  # These two are version linked because they have to be built from the same source, though are different outputs.
> +  version = kasmvnc-xvnc.version;
> +
> +  # We do not build from source because kasmvnc only provides a docker build env. This also does not give
> +  # us static linked builds. Thus it doesn't really matter.

From-source builds are always preferred. Please at least try to do it, it matters rather quite a lot and might even be simpler.

Docker envs are usually only for providing the deps which we can do just fine in Nix.

If it really is too much of a pain to build from source, a binary build is acceptable but not preferred.
