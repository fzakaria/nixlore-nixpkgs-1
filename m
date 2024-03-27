From: "henrirosten" <henrirosten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sbomnix: 1.4.5 -> 1.6.1
Date: Wed, 27 Mar 2024 09:22:31 +0000
Message-ID: <299429.rc1540733581@nixpkgs.nixlore.dev>
In-Reply-To: <299429.rc1540688382@nixpkgs.nixlore.dev>
References: <299429@nixpkgs.nixlore.dev> <299429.rc1540688382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299429#discussion_r1540733581
X-GitHub-Login: henrirosten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sbomnix/default.nix b/pkgs/tools/security/sbomnix/default.nix
> @@ -1,55 +1,271 @@
> [...]
> +
> +  # We need to patch vulnix to add support for runtime-only scan
> +  # ('-C' command-line option) which is currently not available in
> +  # released version of vulnix.
> +  # Pending: https://github.com/nix-community/vulnix/pull/80.
> +  vulnix-patched = vulnix.overrideAttrs (
> +    old: rec {
> +      patches = [

Thanks, this is fixed in [6a9d99c](https://github.com/NixOS/nixpkgs/commit/6a9d99cca1b6ba639e537be7e0a33447a9f3bf27).
