From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Patch flutter 3.13.4
Date: Sat, 21 Oct 2023 21:47:20 +0000
Message-ID: <262188.c1773930026@nixpkgs.nixlore.dev>
In-Reply-To: <262188@nixpkgs.nixlore.dev>
References: <262188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262188#issuecomment-1773930026
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the info! I'm not very familiar with NixOS, so I'm not sure I understand what the reason for these two folders are:
> 
>     * /nix/store/-flutter-wrapped-sdk-links/bin/flutter
> 
>     * /nix/store/-flutter-wrapped-3.13.4/bin/flutter
> 
> 
> Or why the one that appears to be the "full SDK" contains symlinks where the usual executables are. Why can't the SDK on disk be in the same layout as it would be on other platforms?

There are basically 2 main derivations. The first on is the unwrapped derivation and it contains the compiled flutter files (just the SDK, without engine artifacts files and such).

That unwrapped derivation is supposed to be used in by "wrapped" derivation. In this case, it adds files to the cache(such as engine artifacts), sets environment variables by making the `bin/flutter` a bash file that launches the one in the unwrapped derivation, etc.

The wrapped derivations also has symlinks to most of the files in the unwrapped derivation, so that it can be used as a Flutter SDK directory.

This separation is common in Nixpkgs.
