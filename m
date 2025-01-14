From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] perlPackages.(various): fix strictDeps / cross build
Date: Tue, 14 Jan 2025 02:15:47 +0000
Message-ID: <371816.rc1914052750@nixpkgs.nixlore.dev>
In-Reply-To: <371816.patch.575328fe8e7e@nixpkgs.nixlore.dev>
References: <371816@nixpkgs.nixlore.dev> <371816.patch.575328fe8e7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371816#discussion_r1914052750
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -10230,6 +10236,8 @@ with self; {
>        description = "Locate per-dist and per-module shared files";
>        homepage = "https://metacpan.org/release/File-ShareDir";
>        license = with lib.licenses; [ artistic1 gpl1Plus ];
> +      # Can't load module IO, dynamic loading not available in this perl.
> +      broken = stdenv.hostPlatform != stdenv.buildPlatform;

```suggestion
      broken = !(stdenv.buildPlatform.canExecute stdenv.hostPlatform);
```

e.g. we probably don't want to mark broken if it's x86_64 with SSE 4.2 compiling to x86_64 w/ SSE 4.1.

only commenting this once but it applies to the rest of the patch too.
