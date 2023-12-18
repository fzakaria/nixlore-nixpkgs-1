From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] waagent: cleanups
Date: Mon, 18 Dec 2023 12:27:50 +0000
Message-ID: <274220.rc1430080648@nixpkgs.nixlore.dev>
In-Reply-To: <274220.rc1427894491@nixpkgs.nixlore.dev>
References: <274220@nixpkgs.nixlore.dev> <274220.rc1427894491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274220#discussion_r1430080648
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/waagent/default.nix b/pkgs/applications/networking/cluster/waagent/default.nix
> @@ -29,44 +22,33 @@ python39.pkgs.buildPythonPackage rec {
> [...]
> -     wrapProgram "$out/bin/waagent" \
> -         --prefix PYTHONPATH : $PYTHONPATH \
> -         --prefix PATH : "${makeBinPath runtimeDeps}"
> -     patchShebangs --build "$out/bin/"
> +  # The binary entrypoint and udev rules are placed to the wrong place.
> +  # Move them to their default location.
> +  preFixup = ''
> +    mv $out/${python.sitePackages}/usr/sbin $out/bin

Indeed waagent tries to re-execute itself, using argv0, which doesn't work with the way our wrapper works.

I replaced the move to $out/bin with a custom `makeWrapper` call, and disabled the python default binary wrapping procedures.
