From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/72] Minimal set of changes to get FreeBSD stdenv building again
Date: Sun, 17 Mar 2024 10:30:41 +0000
Message-ID: <296581.rc1527467335@nixpkgs.nixlore.dev>
In-Reply-To: <296581.rc1527466348@nixpkgs.nixlore.dev>
References: <296581@nixpkgs.nixlore.dev> <296581.rc1527466348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296581#discussion_r1527467335
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/freebsd/default.nix b/pkgs/stdenv/freebsd/default.nix
> @@ -1,276 +1,460 @@
> [...]
> +      pname = "bootstrap-tools";
> +      version = "9.9.9";
> +      builder = all-bootstrap-files.bash;
> +      args = [ ./unpack-bootstrap-files.sh ];
> +      inherit (all-bootstrap-files) tar unxz mkdir chmod bootstrapFiles;
> +    });
> +
> +    linkBS = (attrs: derivation (attrs // {

it's how i feel about the pure bootstrapping process -_-
