From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gat: init at 0.17.0
Date: Mon, 25 Mar 2024 04:10:39 +0000
Message-ID: <298835.rc1537035002@nixpkgs.nixlore.dev>
In-Reply-To: <298835.patch.6829739ee033@nixpkgs.nixlore.dev>
References: <298835@nixpkgs.nixlore.dev> <298835.patch.6829739ee033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298835#discussion_r1537035002
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gat/package.nix b/pkgs/by-name/ga/gat/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  pname = "gat";
> +  version = "0.17.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "koki-develop";
> +    repo = "gat";
> +    rev = "refs/tags/v${version}";
> +    sha256 = "0yap2rdazcs5d7fhpm03hanbl9jk4y5r3v7j9wpvy9xj3w8c83k9";

Prefer `hash = ...` to `sha256 = ...` Both currently work, but the former will make it easier if the algorithm ever needs to change.

Since there could be different hashing algorithms in use, this make sense.

More info: https://nixos.org/manual/nixpkgs/stable/#fetchurl

> Nixpkgs contributors are currently recommended to use hash.
