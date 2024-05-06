From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pnpm.fetchDeps: init
Date: Mon, 06 May 2024 08:58:40 +0000
Message-ID: <290715.rc1590726704@nixpkgs.nixlore.dev>
In-Reply-To: <290715.r2040296492@nixpkgs.nixlore.dev>
References: <290715@nixpkgs.nixlore.dev> <290715.r2040296492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290715#discussion_r1590726704
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-pnpm-deps/default.nix b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
> @@ -0,0 +1,112 @@
> [...]
> +    "1" = nodePackages.pnpm.overrideAttrs {
> +      name = "pnpm-8.15.5";
> +      src = fetchurl {
> +        url = "https://registry.npmjs.org/pnpm/-/pnpm-8.15.5.tgz";
> +        hash = "sha512-sFGjLH5pWDO4SSbTspuMylclS1ifBknYmcbp0O22cLkex+KkNFm65zdZu1zmGcMmbxFr+THOItHvF1mn5Fqpbw==";
> +      };
> +    };
> +    "2" = nodePackages.pnpm.overrideAttrs {

Hmm I kind of liked how it was less arbitrary before.. I only commented on the namings However my opinion is not so strong regarding this. Perhaps a link to here would be appropriate:

https://github.com/pnpm/spec/tree/fd3238639af86c09b7032cc942bab3438b497036/lockfile#specifications-of-pnpms-lockfile

And perhaps to here: https://github.com/orgs/pnpm/discussions/6857

I also didn't see there spec for lockfile version 9...
