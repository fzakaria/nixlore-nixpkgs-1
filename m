From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qqmusic: init at 1.1.5
Date: Tue, 21 May 2024 08:14:59 +0000
Message-ID: <312961.rc1607856603@nixpkgs.nixlore.dev>
In-Reply-To: <312961.patch.e7ce805987b8@nixpkgs.nixlore.dev>
References: <312961@nixpkgs.nixlore.dev> <312961.patch.e7ce805987b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312961#discussion_r1607856603
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qq/qqmusic/package.nix b/pkgs/by-name/qq/qqmusic/package.nix
> @@ -0,0 +1,140 @@
> [...]
> +    makeWrapper $out/opt/qqmusic $out/bin/qqmusic \
> +      --argv0 "qqmusic" \
> +      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath libraries}"
> +
> +    # Hex patch
> +    # 1. Fix orphaned processes
> +    # 2. Fix search
> +    local _subst="

This looks a bit magical. Is there a more detailed explanation for what this does?
