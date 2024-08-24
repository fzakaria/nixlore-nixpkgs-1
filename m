From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright: package with buildNpmPackage
Date: Sat, 24 Aug 2024 08:11:17 +0000
Message-ID: <302759.rc1729796238@nixpkgs.nixlore.dev>
In-Reply-To: <302759.rc1728820138@nixpkgs.nixlore.dev>
References: <302759@nixpkgs.nixlore.dev> <302759.rc1728820138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302759#discussion_r1729796238
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/playwright/driver.nix b/pkgs/development/web/playwright/driver.nix
> @@ -1,98 +1,194 @@
> [...]
> +    '';
> +  };
> +
> +  playwright = buildNpmPackage {
> +    pname = "playwright";
> +    inherit version src;
> +
> +    sourceRoot = "${src.name}"; # update.sh depends on sourceRoot presence

update.sh script depends on this form.
