From: "RoGreat" <RoGreat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faugus-launcher: init at 1.9.6
Date: Sun, 27 Apr 2025 16:57:02 +0000
Message-ID: <402220.rc2062677166@nixpkgs.nixlore.dev>
In-Reply-To: <402220.rc2062559495@nixpkgs.nixlore.dev>
References: <402220@nixpkgs.nixlore.dev> <402220.rc2062559495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402220#discussion_r2062677166
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/faugus-launcher/package.nix b/pkgs/by-name/fa/faugus-launcher/package.nix
> @@ -0,0 +1,128 @@
> [...]
> +      --replace-fail '/usr/bin/faugus-run' "$out/bin/.faugus-run-wrapped" \
> +      --replace-fail '/usr/bin/faugus-proton-manager' "$out/bin/.faugus-proton-manager-wrapped" \
> +      --replace-fail '/usr/bin/umu-run' "${lib.getExe' umu-launcher "umu-run"}" \
> +      --replace-fail '/usr/bin/mangohud' "${lib.getExe' mangohud "mangohud"}" \
> +      --replace-fail '/usr/bin/gamemoderun' "${lib.getExe' gamemode "gamemoderun"}" \
> +      --replace-fail 'canberra-gtk-play' "${lib.getExe' libcanberra-gtk3 "canberra-gtk-play"}" \
> +      --replace-fail 'icoextract' "${lib.getExe' icoextract "icoextract"}" \
> +      --replace-fail 'shutil.copy(' 'shutil.copyfile('

It feels like it, although it might only affect us due to how permissions are setup in nix. `shutil.copy` returns an `[Errno: 13] Permission Denied` error on images it copies into the config directory. A quick search shows that you can replace it with `shutil.copyfile` as a workaround.
