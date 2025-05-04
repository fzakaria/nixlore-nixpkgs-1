From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] UNFLoader: init at 2.2
Date: Sun, 04 May 2025 21:45:42 +0000
Message-ID: <404193.rc2072721630@nixpkgs.nixlore.dev>
In-Reply-To: <404193.patch.a3702099ff31@nixpkgs.nixlore.dev>
References: <404193@nixpkgs.nixlore.dev> <404193.patch.a3702099ff31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404193#discussion_r2072721630
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unfloader/package.nix b/pkgs/by-name/un/unfloader/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    mkdir -p staticlibs
> +    ln -sf ${libusb1}/lib/libusb-1.0.so staticlibs/libusb-1.0.a
> +    ln -sf ${libftdi1}/lib/libftdi1.so staticlibs/libftdi1.a
> +    export LIBRARY_PATH=$LIBRARY_PATH:$(pwd)/staticlibs
> +  '';
> +  sourceRoot = "${finalAttrs.src.name}/UNFLoader";
> +
> +  installPhase = ''

```suggestion
  installPhase = ''
    runHook preInstall

```
