From: "roastiek" <roastiek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_alsa-ucm-conf:_apply_patch_to_fix_SplitPCM:_Dev?= =?utf-8?q?ice_argument_may_not_b=E2=80=A6?=
Date: Tue, 19 Dec 2023 08:23:15 +0000
Message-ID: <272991.rc1431066174@nixpkgs.nixlore.dev>
In-Reply-To: <272991.patch.92605d2155a8@nixpkgs.nixlore.dev>
References: <272991@nixpkgs.nixlore.dev> <272991.patch.92605d2155a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272991#discussion_r1431066174
X-GitHub-Login: roastiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alsa-ucm-conf/package.nix b/pkgs/by-name/al/alsa-ucm-conf/package.nix
> @@ -9,6 +9,14 @@ stdenv.mkDerivation rec {
> [...]
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      name = "alsa-ucm-conf-splitpcm-device-argument-fix.patch";
> +      url = "https://github.com/alsa-project/alsa-ucm-conf/commit/b68aa52acdd2763fedad5eec0f435fbf43e5ccc6.patch";
> +      hash = "sha256-8WE4+uhi4W7cCSZYmL7uFpcHJ9muX09UkGXyZIpEd9I=";
> +    })

Could you add a comment, that the patch should be removed by the next package upgrade as it is from the master branch?
