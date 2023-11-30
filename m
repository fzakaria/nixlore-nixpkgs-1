From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teeworlds: fix meta.license
Date: Thu, 30 Nov 2023 09:53:04 +0000
Message-ID: <270497.rc1410424613@nixpkgs.nixlore.dev>
In-Reply-To: <270497.rc1410032436@nixpkgs.nixlore.dev>
References: <270497@nixpkgs.nixlore.dev> <270497.rc1410032436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270497#discussion_r1410424613
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/teeworlds/default.nix b/pkgs/games/teeworlds/default.nix
> @@ -93,7 +93,18 @@ stdenv.mkDerivation rec {
>      '';
>  
>      homepage = "https://teeworlds.com/";
> -    license = "BSD-style, see `license.txt'";
> +    license = with lib.licenses; [
> +      # See https://github.com/teeworlds/teeworlds/blob/master/license.txt
> +      zlib # Main license

Wow, good catch!
