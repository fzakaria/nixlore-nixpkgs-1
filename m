From: "BlockListed" <BlockListed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] printrun: add missing platformdirs dependency
Date: Wed, 24 Sep 2025 18:13:43 +0000
Message-ID: <411882.rc2376672607@nixpkgs.nixlore.dev>
In-Reply-To: <411882.rc2367072354@nixpkgs.nixlore.dev>
References: <411882@nixpkgs.nixlore.dev> <411882.rc2367072354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411882#discussion_r2376672607
X-GitHub-Login: BlockListed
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

My testing is showing, that even when the `Path=` directive is removed, the program still functions normally. Now I'm just wondering: is there a command like `substituteInPlace` for deleting a line or do I have to use `sed`?
