From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencv: fix cross compliation by patching protobuf
Date: Sat, 14 Jun 2025 15:45:05 +0000
Message-ID: <415591.rc2147006584@nixpkgs.nixlore.dev>
In-Reply-To: <415591.rc2147004605@nixpkgs.nixlore.dev>
References: <415591@nixpkgs.nixlore.dev> <415591.rc2147004605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415591#discussion_r2147006584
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

I have seen other committers require using merged commits instead of merged PRs. Though you are right that the patch file wouldn't change at this point.
