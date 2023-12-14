From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] authentik: init at 2023.10.7
Date: Thu, 14 Dec 2023 21:32:23 +0000
Message-ID: <271885.rc1427315721@nixpkgs.nixlore.dev>
In-Reply-To: <271885.rc1425901650@nixpkgs.nixlore.dev>
References: <271885@nixpkgs.nixlore.dev> <271885.rc1425901650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271885#discussion_r1427315721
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

I had something like this https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/web-apps/healthchecks/default.nix#L8-L12 in mind
