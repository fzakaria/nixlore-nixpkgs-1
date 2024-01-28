From: "mfrischknecht" <mfrischknecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] djv: fix build issue due to missing `cstdint` include
Date: Sun, 28 Jan 2024 07:05:34 +0000
Message-ID: <284364.rc1468771807@nixpkgs.nixlore.dev>
In-Reply-To: <284364.rc1468688457@nixpkgs.nixlore.dev>
References: <284364@nixpkgs.nixlore.dev> <284364.rc1468688457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284364#discussion_r1468771807
X-GitHub-Login: mfrischknecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/djv/default.nix b/pkgs/applications/graphics/djv/default.nix
> @@ -111,6 +111,11 @@ stdenv.mkDerivation rec {
>    patches = [
>      # Pull fix ending upstream inclusion for gcc-12+ support:
>      #   https://github.com/darbyjohnston/DJV/pull/477
> +    (fetchpatch {

The comment above actually applies to all 3 patches that were already listed, and the new one is the only commit that was left out in that list: https://github.com/darbyjohnston/DJV/pull/477/commits

My guess is that it wasn't included, because it wasn't strictly necessary to build DJV *yet* (before GCC 13).

Would you want to include a comment for each one of them instead? Or should we fetch the entire PR as a patch instead?

(Since it has been merged, this link should be stable: https://github.com/darbyjohnston/DJV/pull/477.patch)
