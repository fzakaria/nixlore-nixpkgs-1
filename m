From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.decoders: init at 1.0.0 with dependencies
Date: Wed, 04 Jun 2025 04:43:44 +0000
Message-ID: <409636.rc2125622040@nixpkgs.nixlore.dev>
In-Reply-To: <409636.patch.25a93d1f13f7@nixpkgs.nixlore.dev>
References: <409636@nixpkgs.nixlore.dev> <409636.patch.25a93d1f13f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409636#discussion_r2125622040
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/bencode/default.nix b/pkgs/development/ocaml-modules/bencode/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  pname = "bencode";
> +  version = "2.0";
> +  minimalOCamlVersion = "4.02.0";
> +
> +  src = fetchurl {
> +    url = "https://github.com/rgrinberg/bencode/archive/${version}.tar.gz";
> +    hash = "sha256-Iz6uCBcSbpxKeBvxMp2DRnK3eVTmuYOk0KKY0eL/B1Y=";
> +  };

You must use `fetchzip` (or `fetchFromGitHub`) here (and don’t forget to update the hash).
