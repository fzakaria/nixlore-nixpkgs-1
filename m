From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Avoid Two Sets of systemd Binaries in System Closure
Date: Wed, 18 Oct 2023 10:35:06 +0000
Message-ID: <261798.rc1363643197@nixpkgs.nixlore.dev>
In-Reply-To: <261798.patch.79f60450063e@nixpkgs.nixlore.dev>
References: <261798@nixpkgs.nixlore.dev> <261798.patch.79f60450063e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261798#discussion_r1363643197
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -697,7 +699,13 @@ stdenv.mkDerivation (finalAttrs: {
>      export DESTDIR=/
>    '';
>  
> -  postInstall = ''
> +  installPhase = ''
> +    runHook preInstall
> +    meson install ${lib.optionalString onlyLibs "--tags devel,libudev,libsystemd"}

This should probably go into `pkgs/development/tools/build-managers/meson/setup-hook.sh`.
