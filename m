From: "proux01" <proux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coqPackages.*: fix Coq shims
Date: Tue, 15 Jul 2025 11:45:27 +0000
Message-ID: <425023.rc2207262267@nixpkgs.nixlore.dev>
In-Reply-To: <425023.rc2207250867@nixpkgs.nixlore.dev>
References: <425023@nixpkgs.nixlore.dev> <425023.rc2207250867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425023#discussion_r2207262267
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/bignums/default.nix b/pkgs/development/coq-modules/bignums/default.nix
> @@ -9,78 +9,68 @@
> [...]
> +        rocqPackages
> +      else
> +        lib.switch coq.coq-version [
> +          (case "9.0" rocqPackages_9_0)
> +          (case "9.1" rocqPackages_9_1)
> +        ] rocqPackages;
> +  in
> +  rp.bignums

Well, the dependency only goes in the direction coqPackages -> rocqPackages (not anything in rocqPackages should ever depend on anything in coqPackages). So as long as rocqPackages is built first, we should be good.
But maybe rocqPackages should be an argument of coqPackages (a bit like ocamlPackages is already, I have some vague rembrance of experimenting with that idea at the begining before dismissing it, don't remember why)
