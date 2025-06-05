From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ocamlPackages.smtml: init at 0.7.0
Date: Thu, 05 Jun 2025 20:04:17 +0000
Message-ID: <414281.rc2130146435@nixpkgs.nixlore.dev>
In-Reply-To: <414281.patch.3f8003cc920a@nixpkgs.nixlore.dev>
References: <414281@nixpkgs.nixlore.dev> <414281.patch.3f8003cc920a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414281#discussion_r2130146435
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

Is it safe to use `fetchurl` with this URL? `fetchzip` might be more adequate.
