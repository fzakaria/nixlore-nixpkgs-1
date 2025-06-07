From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bruno: fix build
Date: Sat, 07 Jun 2025 01:47:03 +0000
Message-ID: <413721.rc2133186386@nixpkgs.nixlore.dev>
In-Reply-To: <413721.patch.9832a4c0ff11@nixpkgs.nixlore.dev>
References: <413721@nixpkgs.nixlore.dev> <413721.patch.9832a4c0ff11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413721#discussion_r2133186386
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/bruno/package.nix b/pkgs/by-name/br/bruno/package.nix
> @@ -73,8 +71,8 @@ buildNpmPackage rec {
>        --replace-fail "useTelemetry({ version });" ""
>  
>      # fix version reported in sidebar and about page
> -    jq '.version |= "${version}"' packages/bruno-electron/package.json | sponge packages/bruno-electron/package.json
> -    jq '.version |= "${version}"' packages/bruno-app/package.json | sponge packages/bruno-app/package.json
> +    ${jq}/bin/jq '.version |= "${version}"' packages/bruno-electron/package.json | ${moreutils}/bin/sponge packages/bruno-electron/package.json

`buildPackages`?
