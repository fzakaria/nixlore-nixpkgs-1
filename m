From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] authentik: init at 2023.10.7
Date: Thu, 14 Dec 2023 20:55:17 +0000
Message-ID: <271885.rc1427273863@nixpkgs.nixlore.dev>
In-Reply-To: <271885.rc1425901650@nixpkgs.nixlore.dev>
References: <271885@nixpkgs.nixlore.dev> <271885.rc1425901650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271885#discussion_r1427273863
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

how would I do that?
