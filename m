From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sbomnix: 1.4.5 -> 1.6.1
Date: Tue, 02 Apr 2024 12:39:17 +0000
Message-ID: <299429.rc1547802301@nixpkgs.nixlore.dev>
In-Reply-To: <299429.patch.70cabcb4d5f8@nixpkgs.nixlore.dev>
References: <299429@nixpkgs.nixlore.dev> <299429.patch.70cabcb4d5f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299429#discussion_r1547802301
X-GitHub-Login: flokli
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

Let's just bump vulnix in separate PR preceeding that, as suggested in https://github.com/NixOS/nixpkgs/pull/299429#issuecomment-2031680395.

It's generally useful, and then we don't need to include all these patches.
