From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: init at 0.12
Date: Sun, 17 Mar 2024 17:02:10 +0000
Message-ID: <293058.rc1527563030@nixpkgs.nixlore.dev>
In-Reply-To: <293058.patch.2c1ea03a1432@nixpkgs.nixlore.dev>
References: <293058@nixpkgs.nixlore.dev> <293058.patch.2c1ea03a1432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293058#discussion_r1527563030
X-GitHub-Login: Scrumplex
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

Does it really *require* a relative path? I wonder if you could just replace `../../../` with am empty string.
