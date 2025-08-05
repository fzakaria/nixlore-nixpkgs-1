From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkgs/top-level/all-packages.nix: add cc & ccChooser
Date: Tue, 05 Aug 2025 17:08:54 +0000
Message-ID: <409851.rc2254887700@nixpkgs.nixlore.dev>
In-Reply-To: <409851.rc2254836738@nixpkgs.nixlore.dev>
References: <409851@nixpkgs.nixlore.dev> <409851.rc2254836738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409851#discussion_r2254887700
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8197,6 +8197,44 @@ with pkgs;
>        null;
>  
>    # We can choose:
> +  ccChooser =
> +    platform: pkgs: fallback:

Is `all-packages.nix` really the place for this? Could there be a "Nixpkgs-specific `lib`"? This function doesn't reference outside variables but takes in `pkgs` so it's not really a fit for `lib`.

Or don't take `pkgs` as a parameter and do what `libcCrossChooser` does by referencing the `with pkgs;` at the top of the file.

`libcCrossChooser` could be simpler, here's how I picture it:

- Currently: `hello` to `buildPackages.clang` to `buildPackages.libcCross` to `buildPackages.targetPackages.bionic` to `buildPackages.targetPackages.stdenvNoCC`
- What it could be: `hello` to `buildPackages.clang` to `buildPackages.targetPackages.libc` to `buildPackages.targetPackages.bionic` to `buildPackages.targetPackages.stdenvNoCC`

Can someone explain this?

Edit: I was looking at a two-month old Nixpkgs clone.. But asking on the stdenv team's Matrix channel.
