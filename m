From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Blender darwin
Date: Thu, 02 May 2024 06:59:03 +0000
Message-ID: <307833.rc1587155699@nixpkgs.nixlore.dev>
In-Reply-To: <307833.rc1585943147@nixpkgs.nixlore.dev>
References: <307833@nixpkgs.nixlore.dev> <307833.rc1585943147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307833#discussion_r1587155699
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -385,7 +385,8 @@ stdenv.mkDerivation (finalAttrs: {
>      license = with lib.licenses; [ gpl2Plus ] ++ lib.optional cudaSupport unfree;
>      platforms = [
>        "aarch64-linux"
> -      "x86_64-darwin"
> +      # the current apple sdk is too old (currently 11_0) and fails to build "metal" on x86_64-darwin
> +      # "x86_64-darwin"

Apologies if my wording was ambiguous. I meant what @veprbl phrased more precisely.
