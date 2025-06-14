From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencv: fix cross compliation by patching protobuf
Date: Sat, 14 Jun 2025 15:53:23 +0000
Message-ID: <415591.rc2147008296@nixpkgs.nixlore.dev>
In-Reply-To: <415591.rc2147004605@nixpkgs.nixlore.dev>
References: <415591@nixpkgs.nixlore.dev> <415591.rc2147004605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415591#discussion_r2147008296
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
> @@ -300,6 +308,11 @@ effectiveStdenv.mkDerivation {
>    patches =
>      [
>        ./cmake-don-t-use-OpenCVFindOpenEXR.patch
> +      # remove patch after opencv v4.12.0
> +      (fetchpatch2 {
> +        url = "https://github.com/opencv/opencv/pull/27428.patch?full_index=1";

going to leave it as is, if someone else objects I have no issue with changing it.
