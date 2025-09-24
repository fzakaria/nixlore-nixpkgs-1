From: "BlockListed" <BlockListed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] printrun: add missing platformdirs dependency
Date: Wed, 24 Sep 2025 17:46:18 +0000
Message-ID: <411882.rc2376573408@nixpkgs.nixlore.dev>
In-Reply-To: <411882.rc2367072354@nixpkgs.nixlore.dev>
References: <411882@nixpkgs.nixlore.dev> <411882.rc2367072354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411882#discussion_r2376573408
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

The problem is that, pronterface uses a desktop entry `Path=/nix/store/aaaa` directive, which sets the working directory. The `Exec=pronterface.py` statement does not have an absolute path.
I could compromise and do a
```
substituteInPlace $out/share/applications/pronterface.desktop \
  --replace-fail "Path=/usr" "Path=$out"
```
, but I just want to reiterate, that the current usage does not result in any absolute Exec paths.
As far as I understand the usage of absolute paths for the working directory should not create the bugs described in the linked issue.
