From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rrdtool: do not autoreconf, split outputs, add tests and metadata
Date: Thu, 18 Jan 2024 11:43:10 +0000
Message-ID: <279865.rc1457324961@nixpkgs.nixlore.dev>
In-Reply-To: <279865.patch.a2331383aa6e@nixpkgs.nixlore.dev>
References: <279865@nixpkgs.nixlore.dev> <279865.patch.a2331383aa6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279865#discussion_r1457324961
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rr/rrdtool/package.nix b/pkgs/by-name/rr/rrdtool/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +, cairo
> +, groff
> +, tcl
> +, darwin
> +, nixosTests
> +}:
> +
> +perl.pkgs.toPerlModule (stdenv.mkDerivation rec {

Consider using the finalAttrs pattern, as rec is an anti-pattern.
