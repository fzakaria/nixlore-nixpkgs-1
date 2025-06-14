From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencv: fix cross compliation by patching protobuf
Date: Sat, 14 Jun 2025 15:42:01 +0000
Message-ID: <415591.rc2147005845@nixpkgs.nixlore.dev>
In-Reply-To: <415591.rc2147004605@nixpkgs.nixlore.dev>
References: <415591@nixpkgs.nixlore.dev> <415591.rc2147004605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415591#discussion_r2147005845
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

I believe we can use them only if they are merged, because then they won't change. only unmerged pr links aren't allowed. as per what I read here https://github.com/NixOS/nixpkgs/pull/405372#issuecomment-2869177801

that pr url is as stable as it gets, unless someone asks github support to delete that pr.

I'm willing to change it to the commit hash and add a comment with the link to the pr if you insist.
