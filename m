From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencv: fix cross compliation by patching protobuf
Date: Sat, 14 Jun 2025 15:35:41 +0000
Message-ID: <415591.rc2147004605@nixpkgs.nixlore.dev>
In-Reply-To: <415591.patch.7b1dc1fb57c4@nixpkgs.nixlore.dev>
References: <415591@nixpkgs.nixlore.dev> <415591.patch.7b1dc1fb57c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415591#discussion_r2147004605
X-GitHub-Login: FliegendeWurst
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

We can't fetch PRs directly, they may change. Since the PR was merged we can use `https://github.com/opencv/opencv/commit/bbe2f50b5d50a282b2260100be9e559067e55fbf.patch?full_index=1` instead
