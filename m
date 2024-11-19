From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] television: init at 0.5.0
Date: Tue, 19 Nov 2024 12:46:15 +0000
Message-ID: <357237.rc1848297563@nixpkgs.nixlore.dev>
In-Reply-To: <357237.rc1848259219@nixpkgs.nixlore.dev>
References: <357237@nixpkgs.nixlore.dev> <357237.rc1848259219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357237#discussion_r1848297563
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/television/package.nix b/pkgs/by-name/te/television/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +}:
> +rustPlatform.buildRustPackage rec {
> +  pname = "television";
> +  version = "0.5.0";
> +  src = fetchFromGitHub {
> +    owner = "alexpasmantier";
> +    repo = pname;
> +    rev = "${version}";

This would be better as `"refs/tags/${version}"` or `"refs/tags/" + version`
