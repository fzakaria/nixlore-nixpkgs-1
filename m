From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crc: 2.36.0 -> 2.49.0
Date: Sat, 03 May 2025 21:43:54 +0000
Message-ID: <400339.rc2072471606@nixpkgs.nixlore.dev>
In-Reply-To: <400339.rc2062915305@nixpkgs.nixlore.dev>
References: <400339@nixpkgs.nixlore.dev> <400339.rc2062915305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400339#discussion_r2072471606
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crc/package.nix b/pkgs/by-name/cr/crc/package.nix
> @@ -5,74 +5,71 @@
> [...]
> +  passthru = {
> +    updateScript = ./update.sh;
> +    tests.version = testers.testVersion {
> +      package = crc;
> +      command = ''
> +        export HOME=$(mktemp -d)
> +        crc version
> +      '';

Should be fixed by https://github.com/NixOS/nixpkgs/pull/403971
