From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notion-app: init at 4.2.0
Date: Wed, 25 Dec 2024 03:40:57 +0000
Message-ID: <367650.rc1897078309@nixpkgs.nixlore.dev>
In-Reply-To: <367650.rc1897060004@nixpkgs.nixlore.dev>
References: <367650@nixpkgs.nixlore.dev> <367650.rc1897060004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367650#discussion_r1897078309
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/notion-app/package.nix b/pkgs/by-name/no/notion-app/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +          nativeBuildInputs = [
> +            finalAttrs.finalPackage
> +            libplist
> +            jq
> +          ];
> +        }
> +        ''
> +          plistutil --infile ${finalAttrs.finalPackage}/Applications/*/Contents/Info.plist --format json | jq --raw-output --join-output '.CFBundleShortVersionString' > $out

I want to add a version check for zip dist. If I don't add this, there will no any test for nixpkg-update.
