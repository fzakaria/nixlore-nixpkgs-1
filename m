From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dnf-plugins-core: init at 4.4.3
Date: Fri, 22 Dec 2023 09:51:47 +0000
Message-ID: <272997.rc1434902773@nixpkgs.nixlore.dev>
In-Reply-To: <272997.rc1434357434@nixpkgs.nixlore.dev>
References: <272997@nixpkgs.nixlore.dev> <272997.rc1434357434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272997#discussion_r1434902773
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dnf4/default.nix b/pkgs/development/python-modules/dnf4/default.nix
> @@ -36,7 +40,8 @@ buildPythonPackage rec {
>      substituteInPlace etc/tmpfiles.d/CMakeLists.txt \
>        --replace "DESTINATION /usr/lib/tmpfiles.d" "DESTINATION $out/usr/lib/tmpfiles.d"
>      substituteInPlace dnf/const.py.in \
> -      --replace "/etc" "$out/etc"
> +      --replace "/etc" "$out/etc" \

I've added a step to move the completion of dnf4 in postInstall. dnf-plugins-core doesn't seem to have a completion script, so not sure what other packages you are referring to.
