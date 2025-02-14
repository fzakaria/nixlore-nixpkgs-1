From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: upgrade to repository2-3
Date: Fri, 14 Feb 2025 21:13:38 +0000
Message-ID: <360151.rc1956722564@nixpkgs.nixlore.dev>
In-Reply-To: <360151.rc1956719178@nixpkgs.nixlore.dev>
References: <360151@nixpkgs.nixlore.dev> <360151.rc1956719178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360151#discussion_r1956722564
X-GitHub-Login: hadilq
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

Sorry, but in my mind it's clear to have an assertion over a null. However, feel free to send the patch and I'll apply it.
