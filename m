From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sbomnix: 1.4.5 -> 1.6.1
Date: Tue, 02 Apr 2024 12:40:04 +0000
Message-ID: <299429.rc1547804265@nixpkgs.nixlore.dev>
In-Reply-To: <299429.patch.70cabcb4d5f8@nixpkgs.nixlore.dev>
References: <299429@nixpkgs.nixlore.dev> <299429.patch.70cabcb4d5f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299429#discussion_r1547804265
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sbomnix/default.nix b/pkgs/tools/security/sbomnix/default.nix
> @@ -1,53 +1,209 @@
> [...]
> +        ./patches/vulnix/0006-fix-failure-to-find-deriver-for-derivation-input-sou.patch
> +        ./patches/vulnix/0007-avoid-unnecessary-nix-invocation-during-closure-scan.patch
> +      ];
> +    }
> +  );
> +
> +  # https://github.com/craigmbooth/nix-visualize (not available in nixpkgs)
> +  nix-visualize = python.pkgs.buildPythonApplication {

This is nixpkgs, so it needs to be added to the python package set (and needs `meta`).
