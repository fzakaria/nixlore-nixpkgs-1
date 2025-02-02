From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pixelflasher: init at 7.11.1.0
Date: Sun, 02 Feb 2025 11:34:11 +0000
Message-ID: <336191.rc1938469121@nixpkgs.nixlore.dev>
In-Reply-To: <336191.patch.e5c477ab5735@nixpkgs.nixlore.dev>
References: <336191@nixpkgs.nixlore.dev> <336191.patch.e5c477ab5735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336191#discussion_r1938469121
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixelflasher/package.nix b/pkgs/by-name/pi/pixelflasher/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +    # we set the default android-tools path for convenience
> +    substituteInPlace config.py --replace-fail \
> +      "platform_tools_path = None" "platform_tools_path = '/run/current-system/sw/bin/'"
> +  '';
> +
> +  buildPhase = ''
> +    sh build.sh
> +  '';

```suggestion
  buildPhase = ''
    runHook preBuild
    chmod +x build.sh
    ./build.sh
    runHook postBuild
  '';
```
