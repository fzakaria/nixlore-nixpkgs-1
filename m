From: "jackyliu16" <jackyliu16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eudic: init at 13.5.2
Date: Fri, 28 Jun 2024 12:38:27 +0000
Message-ID: <322461.rc1658681821@nixpkgs.nixlore.dev>
In-Reply-To: <322461.rc1656966891@nixpkgs.nixlore.dev>
References: <322461@nixpkgs.nixlore.dev> <322461.rc1656966891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322461#discussion_r1658681821
X-GitHub-Login: jackyliu16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/eu/eudic/package.nix b/pkgs/by-name/eu/eudic/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +    echo $out
> +    mkdir -p $out
> +    cp -r usr/* $out/
> +
> +    # Build Wrapper
> +    makeWrapper $out/share/eusoft-eudic/eudic $out/bin/eudic \
> +      --argv0 "eudic" \
> +      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath finalAttrs.buildInputs}"

If we just simpily replace it with cp, then it will display a kind of error like this 

![image](https://github.com/NixOS/nixpkgs/assets/50787361/e9992613-fc69-45a8-9247-37d964794901)

if we just remove it, it will not match the desktop file in application folder, and we have to manual patch it.
