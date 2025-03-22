From: "cjshearer" <cjshearer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixelflasher: init at 7.11.1.0
Date: Sat, 22 Mar 2025 15:19:33 +0000
Message-ID: <387750.rc2008794967@nixpkgs.nixlore.dev>
In-Reply-To: <387750.patch.213e90413c02@nixpkgs.nixlore.dev>
References: <387750@nixpkgs.nixlore.dev> <387750.patch.213e90413c02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387750#discussion_r2008794967
X-GitHub-Login: cjshearer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixelflasher/package.nix b/pkgs/by-name/pi/pixelflasher/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +    in
> +    ''
> +      runHook preBuild
> +
> +      pyinstaller --clean --noconfirm --log-level=DEBUG ${specFile}.spec
> +
> +      runHook postBuild
> +    '';

Also, would the following not better utilize the existing build-scripts?

```nix
  buildPhase = ''
    runHook preBuild
    chmod +x build.sh
    ./build.sh
    runHook postBuild
  '';
```
