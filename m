From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] authentik: init at 2023.10.7
Date: Thu, 14 Dec 2023 20:37:01 +0000
Message-ID: <271885.rc1427258424@nixpkgs.nixlore.dev>
In-Reply-To: <271885.rc1425901650@nixpkgs.nixlore.dev>
References: <271885@nixpkgs.nixlore.dev> <271885.rc1425901650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271885#discussion_r1427258424
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/authentik/package.nix b/pkgs/by-name/au/authentik/package.nix
> @@ -0,0 +1,236 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp -r lifecycle/* $out/bin/
> +
> +    wrapProgram $out/bin/ak --prefix PATH : ${
> +      lib.makeBinPath [ (python3.withPackages (_: [authentik-django])) proxy ]
> +    } --set TMPDIR /dev/shm \

> And it cannot be out of sync because it is built from the same python as this

I think if the python of authentik would be changed via an overlay and be overriden, it could be out of sync. 

> it is not part of the python package set.

I don't think it must become part of it but if we would properly extend the package set, then I think that would be the cleaner solution avoiding potential problems and allowing overlays for authentik itself our of tree and in tree for other dependencies.
