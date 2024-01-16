From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poptracker: init at 0.25.7
Date: Tue, 16 Jan 2024 21:21:01 +0000
Message-ID: <280039.rc1454053710@nixpkgs.nixlore.dev>
In-Reply-To: <280039.rc1452951603@nixpkgs.nixlore.dev>
References: <280039@nixpkgs.nixlore.dev> <280039.rc1452951603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280039#discussion_r1454053710
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/poptracker/package.nix b/pkgs/by-name/po/poptracker/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir $out
> +    cp build/linux-x86_64/poptracker $out
> +    cp -r assets $out/assets

hmm -- a couple of things. when running `result/bin/poptracker` it isn't finding the assets. to debug i added.
```nix
  postPatch = ''
    grep nix/store src/poptracker.cpp
    exit 1
  '';
```
which shows
```
patching file src/poptracker.cpp
    Assets::addSearchPath("/nix/store/f8g9rsi5man2cwrxd83l0ivgzvqvxgs8-assets-path.diff/share/assets");
```
so `placeholder "out"` is resolving for for the fixuped patch rather than for where poptracker will get stored. i recall seeing a way around this, but i can't remember exactly what the workaround is. will have to look around.

second, these lines in `installPhase` need to be removed.
```diff
-    mkdir $out
-   cp build/linux-x86_64/poptracker $out
-   cp -r assets $out/assets
```

not quite sure how nix-shell worked to get the assets, perhaps it added a $out to path as well as $out/bin
