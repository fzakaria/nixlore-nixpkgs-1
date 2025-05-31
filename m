From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi: package build-time tools separately
Date: Sat, 31 May 2025 00:28:25 +0000
Message-ID: <404040.rc2116904993@nixpkgs.nixlore.dev>
In-Reply-To: <404040.rc2115002794@nixpkgs.nixlore.dev>
References: <404040@nixpkgs.nixlore.dev> <404040.rc2115002794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404040#discussion_r2116904993
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/unwrapped.nix b/pkgs/applications/video/kodi/unwrapped.nix
> @@ -186,294 +186,343 @@ let
> [...]
> -})
> +      wrapProgram $out/bin/kodi-send \
> +        --prefix PYTHONPATH : $out/${python3Packages.python.sitePackages}
> +
> +      substituteInPlace $out/share/xsessions/kodi.desktop \
> +        --replace kodi-standalone $out/bin/kodi-standalone
> +
> +      ${buildPackages.file}/bin/file $(find | grep TexturePacker)

Ah thanks, just for debugging! It is removed now
