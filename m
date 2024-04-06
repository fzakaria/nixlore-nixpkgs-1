From: "Rucadi" <Rucadi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smtp4dev: init at 3.3.4
Date: Sat, 06 Apr 2024 10:28:25 +0000
Message-ID: <301010.rc1554563453@nixpkgs.nixlore.dev>
In-Reply-To: <301010.rc1554559356@nixpkgs.nixlore.dev>
References: <301010@nixpkgs.nixlore.dev> <301010.rc1554559356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301010#discussion_r1554563453
X-GitHub-Login: Rucadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smtp4dev/package.nix b/pkgs/by-name/sm/smtp4dev/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    hash = "sha256-ARq5OpFJ4o9KdBXvzOx7QLB8GNfmXWjO0RR4jKP8qRI=";
> +  };
> +
> +  webgui = buildNpmPackage rec {
> +    pname = "smtp4dev-webgui";
> +    inherit version;
> +
> +    src = gsrc + "/Rnwood.Smtp4dev/ClientApp";

this is not possible in nix afaik, since the name is the same it'll not be able to evaluate it, since it's lazy-evaluated. That's the reason of the name-change.
