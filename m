From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rPackages: migrate code generation to use JSON
Date: Mon, 22 Jul 2024 14:10:20 +0000
Message-ID: <328272.rc1686621969@nixpkgs.nixlore.dev>
In-Reply-To: <328272.rc1686495480@nixpkgs.nixlore.dev>
References: <328272@nixpkgs.nixlore.dev> <328272.rc1686495480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328272#discussion_r1686621969
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/generate-r-packages.R b/pkgs/development/r-modules/generate-r-packages.R
> @@ -67,48 +69,36 @@ formatPackage <- function(name, version, sha256, depends, imports, linkingTo) {
> [...]
> +       version=unbox(p$version),
> +       sha256=unbox(p$sha256),
> +       depends=p$depends,
> +       broken=unbox(T)))
> +
> +# TODO: discuss ordering
> +pkgs <- pkgs[order(names(pkgs))]
> +brokenPkgs <- brokenPkgs[order(names(brokenPkgs))]

Okay, so it turns out `sort` and `order` respect the system locale settings which is undesirable.

I have pushed a changed that sets the locale to `C`.

My conjecture is that `setkey` uses the `C` locale by default, that's why everything is sorted already like it is in the original script.
I'm not sure what `setkey` does, so I'm just guessing this part.  

However, `sort` is used for computing `depends`, so it used the system locale for sorting, which is probably not desirable.
