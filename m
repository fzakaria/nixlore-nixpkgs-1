From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich: fix cross build for FreeBSD
Date: Fri, 07 Mar 2025 01:31:07 +0000
Message-ID: <387732.rc1984271238@nixpkgs.nixlore.dev>
In-Reply-To: <387732.rc1984175154@nixpkgs.nixlore.dev>
References: <387732@nixpkgs.nixlore.dev> <387732.rc1984175154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387732#discussion_r1984271238
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
> @@ -166,6 +167,13 @@ buildNpmPackage' {
>      # see https://github.com/immich-app/immich/issues/13971
>      substituteInPlace src/services/backup.service.ts \
>        --replace-fail '`/usr/lib/postgresql/''${databaseMajorVersion}/bin/pg_dumpall`' '`pg_dump`'
> +
> +    # some part of the build wants to use un-prefixed binaries. let them.
> +    mkdir -p $TMP/bin

TMP, TEMP, TMPDIR, and TEMPDIR are all synonyms, set by nix itself! https://github.com/NixOS/nix/blob/2c1447b7f2ed523631471b9a232b462d5e7fb075/src/libstore/unix/build/local-derivation-goal.cc#L1169
