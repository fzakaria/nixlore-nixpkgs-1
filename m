From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: init at 0.12
Date: Sun, 17 Mar 2024 17:45:47 +0000
Message-ID: <293058.rc1527570644@nixpkgs.nixlore.dev>
In-Reply-To: <293058.rc1527563030@nixpkgs.nixlore.dev>
References: <293058@nixpkgs.nixlore.dev> <293058.rc1527563030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293058#discussion_r1527570644
X-GitHub-Login: ckiee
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

> Oh that's real nice then haha I think all that's left to figure out is where to generate the `active_runtime.json` so it can be found by Steam

That's not really in the scope of this package. What do you mean *by steam*? It's the OXR loader's job?
