From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rrdtool: do not autoreconf, split outputs, add tests and metadata
Date: Fri, 19 Jan 2024 08:06:44 +0000
Message-ID: <279865.rc1458543270@nixpkgs.nixlore.dev>
In-Reply-To: <279865.rc1457323347@nixpkgs.nixlore.dev>
References: <279865@nixpkgs.nixlore.dev> <279865.rc1457323347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279865#discussion_r1458543270
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rr/rrdtool/package.nix b/pkgs/by-name/rr/rrdtool/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  pname = "rrdtool";
> +  version = "1.8.0";
> +  outputs = [ "out" "dev" "doc" ];
> +
> +  src = fetchurl {
> +    url = "https://github.com/oetiker/rrdtool-1.x/releases/download/v${version}/rrdtool-${version}.tar.gz";
> +    hash = "sha256-vTdhQTfXqNxSM1lkjrKoFjGjT9kagu1VgZFqUsCEM/Q=";
> +  };

This is a prepared tarball, when `fetchFromGitHub` is used the autoreconf hook needs to be used.
