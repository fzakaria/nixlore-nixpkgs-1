From: "Atry" <Atry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] waagent: cleanups
Date: Thu, 14 Dec 2023 19:17:32 +0000
Message-ID: <274220.rc1427167189@nixpkgs.nixlore.dev>
In-Reply-To: <274220.patch.f12915c4e0c1@nixpkgs.nixlore.dev>
References: <274220@nixpkgs.nixlore.dev> <274220.patch.f12915c4e0c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274220#discussion_r1427167189
X-GitHub-Login: Atry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/waagent/default.nix b/pkgs/applications/networking/cluster/waagent/default.nix
> @@ -29,44 +22,33 @@ python39.pkgs.buildPythonPackage rec {
> [...]
> +  # The binary entrypoint and udev rules are placed to the wrong place.
> +  # Move them to their default location.
> +  preFixup = ''
> +    mv $out/${python.sitePackages}/usr/sbin $out/bin
> +    rm $out/bin/waagent2.0
> +    rmdir $out/${python.sitePackages}/usr
> +
> +    mv $out/${python.sitePackages}/etc $out/

```suggestion
     ${python.pythonOnBuildForHost.interpreter} setup.py install_data --install-dir=$out --root=$out
```
