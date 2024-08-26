From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hatch: hardcode uv executable path
Date: Mon, 26 Aug 2024 01:48:59 +0000
Message-ID: <337354.rc1730514038@nixpkgs.nixlore.dev>
In-Reply-To: <337354.patch.be709723a58b@nixpkgs.nixlore.dev>
References: <337354@nixpkgs.nixlore.dev> <337354.patch.be709723a58b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337354#discussion_r1730514038
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hatch/package.nix b/pkgs/by-name/ha/hatch/package.nix
> @@ -24,12 +24,19 @@ python3.pkgs.buildPythonApplication rec {
>      hash = "sha256-HW2vDVsFrdFRRaPNuGDg9DZpJd8OuYDIqA3KQRa3m9o=";
>    };
>  
> +  patches = [
> +    (replaceVars ./paths.patch {
> +      uv = lib.getExe python3.pkgs.uv;

because splicing dark magic, please give preference to `python3Packages` instead.
