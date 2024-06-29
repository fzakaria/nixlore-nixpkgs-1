From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cacert: 3.101 -> 3.101.1
Date: Sat, 29 Jun 2024 08:38:34 +0000
Message-ID: <323285.rc1659670096@nixpkgs.nixlore.dev>
In-Reply-To: <323285.patch.2fdd709e7a38@nixpkgs.nixlore.dev>
References: <323285@nixpkgs.nixlore.dev> <323285.patch.2fdd709e7a38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323285#discussion_r1659670096
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/cacert/default.nix b/pkgs/data/misc/cacert/default.nix
> @@ -17,10 +17,14 @@
>  }:
>  
>  let
> -  blocklist = writeText "cacert-blocklist.txt" (lib.concatStringsSep "\n" blacklist);
> +  blocklist = writeText "cacert-blocklist.txt" (lib.concatStringsSep "\n" (blacklist ++ [
> +    # GLOBALTRUST 2020: Set Distrust After for TLS and S/MIME after 2024/06/30
> +    # https://bugzilla.mozilla.org/show_bug.cgi?id=1901080
> +    "GLOBALTRUST 2020"

I don't really know if we should do this; consumers of the certstore via p11kit will pick up distrust-after bit properly anyway (assuming that they're using NSS... which should include Chromium and Firefox at least, anyway).

I'm more thinking of this _now_ in time for the impending Entrust distrust; I don't mind as much for GLOBALTRUST in this case.

Certificate policy is hard.
