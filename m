From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archlinux-logout: init at 24.04-01
Date: Mon, 08 Sep 2025 21:11:26 +0000
Message-ID: <412499.rc2331393352@nixpkgs.nixlore.dev>
In-Reply-To: <412499.patch.9b426db3a6fc@nixpkgs.nixlore.dev>
References: <412499@nixpkgs.nixlore.dev> <412499.patch.9b426db3a6fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412499#discussion_r2331393352
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/archlinux-logout/package.nix b/pkgs/by-name/ar/archlinux-logout/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +    substituteInPlace $out/bin/archlinux-logout \
> +      --replace-fail "python3 /usr/share/archlinux-logout/archlinux-logout.py" '${placeholder "out"}/share/archlinux-logout/archlinux-logout.py $@' \
> +      --replace-fail " sh" " bash"
> +    substituteInPlace $out/share/applications/archlinux-betterlockscreen.desktop \
> +      --replace-fail "/usr/bin/" ""
> +    substituteInPlace $out/share/archlinux-logout/Functions.py \
> +      --replace-fail "parents[3]" "parents[2]" \
> +      --replace-fail '"/usr/bin/betterlockscreen"' "True"

Please move all of the patches to the patchPhase. 

Also you can just write `$out` instead of using placeholder in the bash statements.
