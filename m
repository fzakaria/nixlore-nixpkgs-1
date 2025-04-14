From: "guitargeek" <guitargeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: 6.34.06 -> 6.34.08
Date: Mon, 14 Apr 2025 08:56:46 +0000
Message-ID: <398477.rc2041710344@nixpkgs.nixlore.dev>
In-Reply-To: <398477.patch.799e37ee6b34@nixpkgs.nixlore.dev>
References: <398477@nixpkgs.nixlore.dev> <398477.patch.799e37ee6b34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398477#discussion_r2041710344
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/root/package.nix b/pkgs/by-name/ro/root/package.nix
> @@ -137,9 +137,6 @@ stdenv.mkDerivation rec {
>        # Eliminate impure reference to /System/Library/PrivateFrameworks
>        substituteInPlace core/macosx/CMakeLists.txt \
>          --replace-fail "-F/System/Library/PrivateFrameworks " ""
> -      # Just like in libpng/12.nix to build the builtin libpng on macOS

Thanks for removing that! The whole point of the patch release was actually to make ROOT compatible with the new Apple Clang, which also meant that this patch is not necessary anymore
