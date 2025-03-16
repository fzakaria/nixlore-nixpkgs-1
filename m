From: "dje4321" <dje4321@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/fprintd: add elanmoc2 support
Date: Sun, 16 Mar 2025 06:08:03 +0000
Message-ID: <363609.rc1997494346@nixpkgs.nixlore.dev>
In-Reply-To: <363609.patch.780f2002ebe8@nixpkgs.nixlore.dev>
References: <363609@nixpkgs.nixlore.dev> <363609.patch.780f2002ebe8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363609#discussion_r1997494346
X-GitHub-Login: dje4321
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/fprintd.nix b/nixos/modules/services/security/fprintd.nix
> @@ -1,14 +1,29 @@
> [...]
> +    libfprint = prev.libfprint.overrideAttrs (old: {
> +      src = builtins.fetchGit {
> +        url = "https://gitlab.freedesktop.org/depau/libfprint.git";
> +        ref = "elanmoc2";
> +        rev = "f4439ce96b2938fea8d4f42223d7faea05bd4048";
> +      };
> +    });
> +    fprintd = prev.fprintd.overrideAttrs (old: {

to maintain compatibility with fprintd, a maintainer for elanmoc2 is almost certainly going to be required before a merge can reasonably happen. Either upstream or locally for usage in nixpkgs
