From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dnf-plugins-core: init at 4.4.3
Date: Thu, 21 Dec 2023 11:10:03 +0000
Message-ID: <272997.rc1433927841@nixpkgs.nixlore.dev>
In-Reply-To: <272997.patch.64365bbfced4@nixpkgs.nixlore.dev>
References: <272997@nixpkgs.nixlore.dev> <272997.patch.64365bbfced4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272997#discussion_r1433927841
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dnf-plugins-core/default.nix b/pkgs/development/python-modules/dnf-plugins-core/default.nix
> @@ -0,0 +1,123 @@
> [...]
> +    substituteInPlace CMakeLists.txt \
> +      --replace "@PYTHON_INSTALL_DIR@" "$out/${python.sitePackages}" \
> +      --replace "SYSCONFDIR /etc" "SYSCONFDIR $out/etc" \
> +      --replace "SYSTEMD_DIR /usr/lib/systemd/system" "SYSTEMD_DIR $out/lib/systemd/system"
> +    substituteInPlace doc/CMakeLists.txt \
> +      --replace 'SPHINX_BUILD_NAME "sphinx-build-3"' 'SPHINX_BUILD_NAME "${sphinx}/bin/sphinx-build"'
> +    substituteInPlace libexec/CMakeLists.txt \
> +      --replace "DESTINATION libexec" "DESTINATION $out/bin"

Usually libexec is binaries that are used by the main program and not really by the user directly, why are you moving these to bin?
