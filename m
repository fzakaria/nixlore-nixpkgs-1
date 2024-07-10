From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maelstrom-clj: init at 0.2.3
Date: Wed, 10 Jul 2024 14:13:40 +0000
Message-ID: <325642.rc1672360122@nixpkgs.nixlore.dev>
In-Reply-To: <325642.patch.7f3e7bcf4eb1@nixpkgs.nixlore.dev>
References: <325642@nixpkgs.nixlore.dev> <325642.patch.7f3e7bcf4eb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325642#discussion_r1672360122
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maelstrom-clj/package.nix b/pkgs/by-name/ma/maelstrom-clj/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +,
> +}:
> +stdenv.mkDerivation rec {
> +  pname = "maelstrom";
> +  version = "0.2.3";
> +
> +  src = fetchurl {
> +    url = "https://github.com/jepsen-io/maelstrom/releases/download/v${version}/maelstrom.tar.bz2";

We should directly fetch from github via fetchFromGitHub of possible, to avoid any issues or sneak ins in to the tarball.
