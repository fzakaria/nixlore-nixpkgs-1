From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ocamlPackages.smtml: init at 0.7.0
Date: Fri, 06 Jun 2025 06:04:54 +0000
Message-ID: <414281.rc2131565219@nixpkgs.nixlore.dev>
In-Reply-To: <414281.rc2130146435@nixpkgs.nixlore.dev>
References: <414281@nixpkgs.nixlore.dev> <414281.rc2130146435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414281#discussion_r2131565219
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/hc/default.nix b/pkgs/development/ocaml-modules/hc/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +buildDunePackage rec {
> +  pname = "hc";
> +  version = "0.5";
> +
> +  # upstream git server is misconfigured and cannot be cloned
> +  src = fetchurl {
> +    url = "https://git.zapashcanon.fr/zapashcanon/hc/archive/${version}.tar.gz";

It is not about `fetchurl` but rather about the web server you are downloading from. If you download this twice (say today and next year), will you get identical responses? For instance, it is known that github and gitlab do not have this property: the `.tar.gz` archive is generated on demand and cached only for some time, meaning that when the archive is regenerated, its predicted hash is wrong.

To avoid this issue, `fetchzip` unpacks the archive and normalizes some file meta-data before computing the hash: so two archive with the same contents will have the same hash when using `fetchzip` but may have different hashes when using `fetchurl`.
