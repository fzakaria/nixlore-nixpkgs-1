From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] changeme: init at 1.2.3
Date: Sat, 17 Aug 2024 09:42:17 +0000
Message-ID: <325188.rc1720749054@nixpkgs.nixlore.dev>
In-Reply-To: <325188.patch.e04f1a7f3d60@nixpkgs.nixlore.dev>
References: <325188@nixpkgs.nixlore.dev> <325188.patch.e04f1a7f3d60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325188#discussion_r1720749054
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/changeme/package.nix b/pkgs/by-name/ch/changeme/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +  '';
> +
> +  fixupPhase = ''
> +    runHook preFixup
> +
> +    makeWrapper "${python3Packages.python.interpreter}" "$out/bin/changeme" \
> +      --set PYTHONPATH "$out/share/changeme/changeme.py" \
> +      --add-flags "$out/share/changeme/changeme.py"

Can we use `makeWrapperArgs` instead?
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters
