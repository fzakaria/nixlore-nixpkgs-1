From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sqlite, sqlite-analyzer: 3.43.2 -> 3.44.2
Date: Wed, 29 Nov 2023 12:13:07 +0000
Message-ID: <264927.rc1409194460@nixpkgs.nixlore.dev>
In-Reply-To: <264927.patch.d1c585a79087@nixpkgs.nixlore.dev>
References: <264927@nixpkgs.nixlore.dev> <264927.patch.d1c585a79087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264927#discussion_r1409194460
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -607,7 +607,20 @@ lib.makeScope pkgs.newScope (self: with self; {
> [...]
> +            # the backport.
> +            (fetchpatch {
> +              name = "sqlite-3.44.0.patch";
> +              url = "https://github.com/php/php-src/commit/2a4775d6a73e9f6d4fc8e7df6f052aa18790a8e9.patch";
> +              hash = "sha256-2VNfURGZmIEXtoLxOLX5wec9mqNGEWPY3ofCMw4E7S0=";
> +              excludes = [ "NEWS" ];
> +            })
> +          ];

```suggestion
          patches = lib.optionals (stdenv.isi686 && stdenv.isLinux) [
            ../development/interpreters/php/skip-sqlite3_bind_bug68849.phpt.patch
          ] ++ lib.optionals (!(lib.versionAtLeast php.version "8.3")) [
            # Fix failing "sqlite3_defensive.phpt" test caused by
            # sqlite-3.44.0 compatibility:
            #   https://github.com/NixOS/nixpkgs/pull/264927#issuecomment-1830827387
            # The patch is already backported to php-8.3.0. Older versions are pending
            # the backport.
            (fetchpatch {
              name = "sqlite-3.44.0.patch";
              url = "https://github.com/php/php-src/commit/2a4775d6a73e9f6d4fc8e7df6f052aa18790a8e9.patch";
              hash = "sha256-2VNfURGZmIEXtoLxOLX5wec9mqNGEWPY3ofCMw4E7S0=";
              excludes = [ "NEWS" ];
            })
          ];
```
