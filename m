From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] authentik: init at 2023.10.7
Date: Thu, 14 Dec 2023 12:31:30 +0000
Message-ID: <271885.rc1426659783@nixpkgs.nixlore.dev>
In-Reply-To: <271885.rc1425901650@nixpkgs.nixlore.dev>
References: <271885@nixpkgs.nixlore.dev> <271885.rc1425901650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271885#discussion_r1426659783
X-GitHub-Login: jvanbruegge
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

Also the package is the one that is build earlier, it is not part of the python package set. And it cannot be out of sync because it is built from the same python as this
