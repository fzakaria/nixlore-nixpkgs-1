From: "muggenhor" <muggenhor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix/avahi handle bogus services gracefully
Date: Mon, 25 Mar 2024 10:30:58 +0000
Message-ID: <298069.rc1537370330@nixpkgs.nixlore.dev>
In-Reply-To: <298069.rc1536768986@nixpkgs.nixlore.dev>
References: <298069@nixpkgs.nixlore.dev> <298069.rc1536768986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298069#discussion_r1537370330
X-GitHub-Login: muggenhor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/avahi/default.nix b/pkgs/development/libraries/avahi/default.nix
> @@ -79,12 +79,27 @@ stdenv.mkDerivation rec {
>        sha256 = "sha256-4dG+5ZHDa+A4/CszYS8uXWlpmA89m7/jhbZ7rheMs7U=";
>      })
>      # https://github.com/lathiat/avahi/pull/499 merged Oct 25
> -    # (but with the changes to '.github/workflows/smoke-tests.sh removed)
> -    ./CVE-2023-38471-2.patch
> +    (fetchpatch {
> +      name = "CVE-2023-38471-2.patch";
> +      url = "https://github.com/avahi/avahi/commit/b9419c64a20e79e4467aca13a4119af2a5d41ff3.patch";

I'll do that where possible (for the new patches). This neat separation of commits doesn't exist for all PRs though.
