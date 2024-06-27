From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eudic: init at 13.5.2
Date: Thu, 27 Jun 2024 11:27:32 +0000
Message-ID: <322461.rc1656965957@nixpkgs.nixlore.dev>
In-Reply-To: <322461.patch.3b9f4e913bed@nixpkgs.nixlore.dev>
References: <322461@nixpkgs.nixlore.dev> <322461.patch.3b9f4e913bed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322461#discussion_r1656965957
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/eu/eudic/package.nix b/pkgs/by-name/eu/eudic/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +    # Copy & Paste Original File
> +    echo $out
> +    mkdir -p $out
> +    cp -r usr/* $out/
> +
> +    # Build Wrapper
> +    makeWrapper $out/share/eusoft-eudic/eudic $out/bin/eudic \
> +      --argv0 "eudic" \

```suggestion
      --inherit-argv0 \
```
https://github.com/NixOS/nixpkgs/blob/febf0c45943643f076d39bce6cd6f90ce20b2eaa/pkgs/build-support/setup-hooks/make-wrapper.sh#L16C3-L16C18
