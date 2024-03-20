From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: init at 0.12
Date: Wed, 20 Mar 2024 01:00:46 +0000
Message-ID: <293058.rc1531401247@nixpkgs.nixlore.dev>
In-Reply-To: <293058.rc1527563030@nixpkgs.nixlore.dev>
References: <293058@nixpkgs.nixlore.dev> <293058.rc1527563030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293058#discussion_r1531401247
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wivrn/package.nix b/pkgs/by-name/wi/wivrn/package.nix
> @@ -0,0 +1,120 @@
> [...]
> +  # The CMakeList has relative directory paths that cause malformation of the path. https://github.com/Meumeu/WiVRn/issues/47
> +  # What it is: ../../..//nix/store/...
> +  # What it should be: ../../../../nix/store/...
> +  # Details about the required path here (Section 3): https://monado.freedesktop.org/valve-index-setup.html
> +  patchPhase = ''
> +    substituteInPlace ./server/CMakeLists.txt \
> +      --replace "../../../" "../../../.."
> +  '';

Nevermind, that variables should theoretically be able to add a second path by separating it with a colon like so: `PRESSURE_VESSEL_FILESYSTEMS_RW="$XDG_RUNTIME_DIR/wivrn_comp_ipc:/etc/xdg/openxr/1/active_runtime.json" %command%` but I cannot get that to work. I'll try to open an issue upstream and see if I can get something done about it there
