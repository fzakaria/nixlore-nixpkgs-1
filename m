From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tinyxxd: init at 1.3.5, use as default xxd
Date: Thu, 29 Aug 2024 15:10:38 +0000
Message-ID: <335277.rc1736441391@nixpkgs.nixlore.dev>
In-Reply-To: <335277.patch.9994e4df96fd@nixpkgs.nixlore.dev>
References: <335277@nixpkgs.nixlore.dev> <335277.patch.9994e4df96fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335277#discussion_r1736441391
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tinyxxd/package.nix b/pkgs/by-name/ti/tinyxxd/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  meta = {
> +    homepage = "https://github.com/xyproto/tinyxxd";
> +    description = "Drop-in replacement and standalone version of the hex dump utility that comes with ViM";
> +    license = [
> +      lib.licenses.mit
> +      lib.licenses.gpl2Only
> +    ];

This implies `MIT AND GPL-2.0-only`, whereas it’s actually `OR`. The two options used in‐tree here are `license = lib.licenses.mit; # OR GPL-2.0-only` (my preference, as we can choose which licence to use as a downstream, and the GPL’s requirements are a superset of MIT’s), or `license = [ lib.licenses.mit /*or*/ lib.licenses.gpl2Only ];` (somewhat incoherent IMO, if you consider how it works with a case where a package is available under e.g. either the AGPL or an unfree licence, but more popular in the tree despite this).

We really need to just encode full SPDX expressions already…
