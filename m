From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix/avahi handle bogus services gracefully
Date: Sun, 24 Mar 2024 08:50:50 +0000
Message-ID: <298069.rc1536768986@nixpkgs.nixlore.dev>
In-Reply-To: <298069.patch.a4e8e2477ac5@nixpkgs.nixlore.dev>
References: <298069@nixpkgs.nixlore.dev> <298069.patch.a4e8e2477ac5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298069#discussion_r1536768986
X-GitHub-Login: jtojnar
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

The smoke test is in a separate commit so we can pick https://github.com/avahi/avahi/commit/b675f70739f404342f7f78635d6e2dcd85a13460 instead of the merge commit. Does not really matter, will only save us a single line.
