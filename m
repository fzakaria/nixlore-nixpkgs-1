From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gerbolyze: init at v3.1.7, gerbonara: init at v1.2.0
Date: Mon, 05 Feb 2024 23:11:27 +0000
Message-ID: <286368.rc1479036240@nixpkgs.nixlore.dev>
In-Reply-To: <286368.rc1479015463@nixpkgs.nixlore.dev>
References: <286368@nixpkgs.nixlore.dev> <286368.rc1479015463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286368#discussion_r1479036240
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gerbolyze/package.nix b/pkgs/by-name/ge/gerbolyze/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +let
> +  pname = "gerbolyze";
> +  version = "v3.1.7";
> +  src = fetchFromGitHub {
> +    owner = "jaseg";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sha256-0iTelSlUJUafclRowwsUAoO44nc/AXaOKXnZKfKOIaE=";

pname should not be used here; it is not related to repo and can cause breakages down the track. This sort of thing is often advised against.

About the version, it's custom to use the numeric version number in the package version while the git tag is used in `rev`. From a style perspective I don't have much of an opinion on this but using a letter at the beginning of a package version could fool package databases such as repology.org and pkgs.org into thinking that we have a later version of the package than other package repos do.
