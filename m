From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] printrun: add missing platformdirs dependency
Date: Wed, 24 Sep 2025 17:54:25 +0000
Message-ID: <411882.rc2376602853@nixpkgs.nixlore.dev>
In-Reply-To: <411882.rc2367072354@nixpkgs.nixlore.dev>
References: <411882@nixpkgs.nixlore.dev> <411882.rc2367072354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411882#discussion_r2376602853
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/printrun/package.nix b/pkgs/by-name/pr/printrun/package.nix
> @@ -18,46 +19,41 @@ python3Packages.buildPythonApplication rec {
> [...]
>    postInstall = ''
> -    for f in $out/share/applications/*.desktop; do
> -      sed -i -e "s|/usr/|$out/|g" "$f"
> -    done
> +    substituteInPlace $out/share/applications/*.desktop \
> +      --replace-fail /usr/bin/ ""
> +    substituteInPlace $out/share/applications/pronterface.desktop \
> +      --replace-fail /usr "$out"

> As far as I understand the usage of absolute paths for the working directory should not create the bugs described in the linked issue.

It does. Any absolute path will become invalid after a while, even if the desktop entry is copied to ~/.config/autostart.
