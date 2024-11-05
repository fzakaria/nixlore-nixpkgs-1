From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autogluon: init at version 1.1.1
Date: Tue, 05 Nov 2024 16:08:34 +0000
Message-ID: <340365.rc1829627466@nixpkgs.nixlore.dev>
In-Reply-To: <340365.patch.78a71fc6deb8@nixpkgs.nixlore.dev>
References: <340365@nixpkgs.nixlore.dev> <340365.patch.78a71fc6deb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340365#discussion_r1829627466
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autogluon/package.nix b/pkgs/by-name/au/autogluon/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +        pushd $subpackage
> +        ${python3Packages.python.interpreter} setup.py install --prefix=$out --single-version-externally-managed --root=/
> +        popd
> +      fi
> +    done
> +  '';
> +
> +  # No postFixup needed as this is a Python library package with no executables in $out/bin

Then it should be in python-modules. As is, this package will only contain a single file `autogluon-1.1.1-py3-none-any.whl`...
