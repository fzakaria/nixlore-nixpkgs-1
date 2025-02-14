From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: upgrade to repository2-3
Date: Fri, 14 Feb 2025 21:15:59 +0000
Message-ID: <360151.rc1956724443@nixpkgs.nixlore.dev>
In-Reply-To: <360151.rc1956719178@nixpkgs.nixlore.dev>
References: <360151@nixpkgs.nixlore.dev> <360151.rc1956719178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360151#discussion_r1956724443
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/compose-android-packages.nix b/pkgs/development/mobile/androidenv/compose-android-packages.nix
> @@ -71,9 +97,21 @@ let
> [...]
> +                isTargetArc = if builtins.hasAttr "arch" archive then
> +                  archive.arch == arch || archive.arch == "all" else true;
> +              in
> +                isTargetOs && isTargetArc
> +            ) value;
> +          in
> +          assert lib.assertMsg (builtins.length validArchives > 0) "No valid archives for ${lib.concatMapStringsSep "." (x: ''"${x}"'') path} for os=${os}, arch=${arch}";
> +          lib.last (map (archive:

Fair. I wonder if we'd have to tryEval or something.

In any case, I think if we'd like to submit it this way after @rosscomputerguy checks on aarch64 that's fine with me as it'll unblock people.
