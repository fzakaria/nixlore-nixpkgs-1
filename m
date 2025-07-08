From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.ruamel-yaml: some improvements
Date: Tue, 08 Jul 2025 12:27:37 +0000
Message-ID: <421313.rc2192380918@nixpkgs.nixlore.dev>
In-Reply-To: <421313.rc2192200996@nixpkgs.nixlore.dev>
References: <421313@nixpkgs.nixlore.dev> <421313.rc2192200996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421313#discussion_r2192380918
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchhg/default.nix b/pkgs/build-support/fetchhg/default.nix
> @@ -3,39 +3,71 @@
> [...]
> -else
> -  # TODO: statically check if mercurial as the https support if the url starts with https.
> -  stdenvNoCC.mkDerivation {
> -    name = "hg-archive" + (lib.optionalString (name != null) "-${name}");
> -    builder = ./builder.sh;
> -    nativeBuildInputs = [ mercurial ];
> +lib.extendMkDerivation {
> +  constructDrv = stdenvNoCC.mkDerivation;

This seems reasonable. I'll make this change when I get back to my laptop.
