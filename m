From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faugus-launcher: init at 1.9.6
Date: Sun, 27 Apr 2025 08:17:38 +0000
Message-ID: <402220.rc2062544165@nixpkgs.nixlore.dev>
In-Reply-To: <402220.patch.eb409aa6ff0c@nixpkgs.nixlore.dev>
References: <402220@nixpkgs.nixlore.dev> <402220.patch.eb409aa6ff0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402220#discussion_r2062544165
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/faugus-launcher/package.nix b/pkgs/by-name/fa/faugus-launcher/package.nix
> @@ -0,0 +1,128 @@
> [...]
> +      --replace-fail '/usr/share' "$out/share" \
> +      --replace-fail '/usr/bin/faugus-components' "$out/bin/.faugus-components-wrapped" \
> +      --replace-fail '/usr/lib/libgamemode.so.0' "${lib.getLib gamemode}/lib/libgamemode.so.0" \
> +      --replace-fail '/usr/lib32/libgamemode.so.0' "${lib.getLib gamemode}/lib/libgamemode.so.0" \
> +      --replace-fail '/usr/lib/x86_64-linux-gnu/libgamemode.so.0' "${lib.getLib gamemode}/lib/libgamemode.so.0" \
> +      --replace-fail '/usr/lib64/libgamemode.so.0' "${lib.getLib gamemode}/lib/libgamemode.so.0" \
> +      --replace-fail 'canberra-gtk-play' "${lib.getExe' libcanberra-gtk3 "canberra-gtk-play"}" \
> +      --replace-fail '/bin/bash' "${lib.getExe' bash "bash"}"

You probably want [`patchShebangs`](https://nixos.org/manual/nixpkgs/unstable/#patch-shebangs.sh) instead.
