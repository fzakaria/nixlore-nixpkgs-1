From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intelephense: remove from nodePackages
Date: Sun, 01 Sep 2024 08:59:03 +0000
Message-ID: <338761.rc1740011147@nixpkgs.nixlore.dev>
In-Reply-To: <338761.patch.6776764639f7@nixpkgs.nixlore.dev>
References: <338761@nixpkgs.nixlore.dev> <338761.patch.6776764639f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338761#discussion_r1740011147
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intelephense/package.nix b/pkgs/by-name/in/intelephense/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  pname = "intelephense";
> +  version = "1.12.5";
> +in
> +buildNpmPackage {
> +  inherit pname version;
> +
> +  src = fetchurl {
> +    url = "https://registry.npmjs.org/${pname}/-/${pname}-${version}.tgz";

Usually we try to avoid re-using `pname`. Use the string literal instead.
