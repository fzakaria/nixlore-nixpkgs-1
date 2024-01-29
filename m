From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] handheld-daemon: init at 1.1.0
Date: Mon, 29 Jan 2024 19:52:06 +0000
Message-ID: <277661.rc1470125260@nixpkgs.nixlore.dev>
In-Reply-To: <277661.rc1470103784@nixpkgs.nixlore.dev>
References: <277661@nixpkgs.nixlore.dev> <277661.rc1470103784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277661#discussion_r1470125260
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/handheld-daemon/package.nix b/pkgs/by-name/ha/handheld-daemon/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  pname = "handheld-daemon";
> +  version = "1.1.0";
> +  format = "pyproject";
> +
> +  src = fetchFromGitHub {
> +    owner = "hhd-dev";
> +    repo = "hhd";
> +    rev = "abe34c6841476f5b41afe30ee18ff3e510402d68";

It's better to use `rev = "v${version}" (or rev = "refs/tags/v${version}" for the more more prudent-minded) to facilitate package updates.
