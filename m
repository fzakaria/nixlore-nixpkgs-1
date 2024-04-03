From: "henrirosten" <henrirosten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sbomnix: 1.4.5 -> 1.6.1
Date: Wed, 03 Apr 2024 10:11:31 +0000
Message-ID: <299429.rc1549412913@nixpkgs.nixlore.dev>
In-Reply-To: <299429.rc1547802301@nixpkgs.nixlore.dev>
References: <299429@nixpkgs.nixlore.dev> <299429.rc1547802301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299429#discussion_r1549412913
X-GitHub-Login: henrirosten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sbomnix/default.nix b/pkgs/tools/security/sbomnix/default.nix
> @@ -1,53 +1,209 @@
> [...]
> +
> +  '';
> +
> +  # We need to patch vulnix to add support for runtime-only scan
> +  # ('-C' command-line option) which is currently not available in
> +  # released version of vulnix.
> +  # Pending: https://github.com/nix-community/vulnix/pull/80.
> +  vulnix-patched = vulnix.overrideAttrs (

This PR needs to wait for and rebase once https://github.com/NixOS/nixpkgs/pull/301154 is merged. Commit https://github.com/NixOS/nixpkgs/pull/299429/commits/97265fdaec7bcf5bb65b2ef1341191c643c8b9f5 is included in this PR only for testing.
