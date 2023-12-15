From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] waagent: cleanups
Date: Fri, 15 Dec 2023 11:56:35 +0000
Message-ID: <274220.rc1427894491@nixpkgs.nixlore.dev>
In-Reply-To: <274220.patch.f12915c4e0c1@nixpkgs.nixlore.dev>
References: <274220@nixpkgs.nixlore.dev> <274220.patch.f12915c4e0c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274220#discussion_r1427894491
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

It might be waagent tries to re-execute itself with the python interpreter and fails on the bash script. I also need to take a look into that.

```
Dec 15 11:54:41 mymachine waagent[2039]:     PATH=${PATH:+':'$PATH':'}
Dec 15 11:54:41 mymachine waagent[2039]:          ^
Dec 15 11:54:41 mymachine waagent[2039]: SyntaxError: invalid syntax
Dec 15 11:54:42 mymachine waagent[2046]:   File "/nix/store/pallmwamaz2fmp515nfj98df6jdhfkc1-waagent-2.8.0.11/bin/waagent", line 2
Dec 15 11:54:42 mymachine waagent[2046]:     PATH=${PATH:+':'$PATH':'}
Dec 15 11:54:42 mymachine waagent[2046]:          ^
```
