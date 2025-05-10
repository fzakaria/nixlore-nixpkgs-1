From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hplip: 3.24.4 -> 3.25.2
Date: Sat, 10 May 2025 17:47:00 +0000
Message-ID: <405774.rc2083256148@nixpkgs.nixlore.dev>
In-Reply-To: <405774.patch.34a65cfa85db@nixpkgs.nixlore.dev>
References: <405774@nixpkgs.nixlore.dev> <405774.patch.34a65cfa85db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405774#discussion_r2083256148
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hp/hplip/package.nix b/pkgs/by-name/hp/hplip/package.nix
> @@ -161,8 +161,11 @@ python3Packages.buildPythonApplication {
>    postPatch = ''
>      # https://github.com/NixOS/nixpkgs/issues/44230
>      substituteInPlace createPPD.sh \
> -      --replace ppdc "${cups}/bin/ppdc" \
> -      --replace "gzip -c" "gzip -cn"
> +      --replace-fail ppdc "${cups}/bin/ppdc" \

In my opinion, it would be better to put changes like `--replace-fail` and `with lib;` below (both of which I highly endorse :+1: ) into separate commits, to ease bisection and reversion.  There is currently a [discussion about formal policy regarding commit separation](https://github.com/NixOS/nixpkgs/pull/400934).  But this is just for your information -- I would not consider this a blocker (and it wouldn't be my call anyway since I'm not a committer).
