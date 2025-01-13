From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: antares
Date: Mon, 13 Jan 2025 01:20:38 +0000
Message-ID: <373336.c2586020217@nixpkgs.nixlore.dev>
In-Reply-To: <373336@nixpkgs.nixlore.dev>
References: <373336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373336#issuecomment-2586020217
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is a failed attempt. Long story short, the configure script is very specific about the submodules
```nix
{
  lib,
  stdenv,
  fetchgit,
  clang,
  python3,
  nix-update-script,
  versionCheckHook,
  git,
}:

stdenv.mkDerivation (finalAttrs: {
  # confict with other antares package
  pname = "antares-game";
  version = "0.9.1";

  src = fetchgit {
    url = "https://github.com/arescentral/antares.git";
    tag = "v${finalAttrs.version}";
    hash = "";
    fetchSubmodules = true;
    # postFetch = ''
    #   git -C $out submodule update --init build ext data
    # '';
  };

  nativeBuildInputs = [
    python3
    git
  ];

  buildInputs = [
  ];

  # configurePhase = ''
  #   runHook preConfigure
  #   ls -la
  #   git submodule update --init build ext data
  #   ./configure
  #   runHook postConfigure
  # '';


  # nativeInstallCheckHooks = [
  #   versionCheckHook
  # ];
  # doInstallCheck = true;

  passthru = {
    updateScript = nix-update-script { };
  };

  meta = {
    description = "";
    homepage = "";
    license = with lib.licenses; [ gpl3Only lgpl3Only ];
    platforms = lib.platforms.darwin;
    maintainers = with lib.maintainers; [ ethancedwards8 ];
    # mainProgram = "";
  };
})
```
