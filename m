From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] forgejo-runner: 4.0.1 -> 5.0.3, various quality-of-life improvements
Date: Sun, 01 Dec 2024 20:09:27 +0000
Message-ID: <360535.rc1865001396@nixpkgs.nixlore.dev>
In-Reply-To: <360535.rc1864715995@nixpkgs.nixlore.dev>
References: <360535@nixpkgs.nixlore.dev> <360535.rc1864715995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360535#discussion_r1865001396
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/forgejo-runner/package.nix b/pkgs/by-name/fo/forgejo-runner/package.nix
> @@ -1,47 +1,63 @@
> [...]
> -    inherit (nixosTests.forgejo) sqlite3;
> -    version = testers.testVersion {
> -      package = forgejo-runner;
> -      version = src.rev;
> -    };
> +  passthru = {
> +    updateScript = nix-update-script { };
> +    tests.sqlite3 = nixosTests.forgejo.sqlite3;

Yep, seems sensible, thanks! :+1:
