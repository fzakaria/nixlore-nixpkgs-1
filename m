From: "cjshearer" <cjshearer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ytmdesktop
Date: Wed, 05 Jun 2024 14:46:38 +0000
Message-ID: <298748.c2150250484@nixpkgs.nixlore.dev>
In-Reply-To: <298748@nixpkgs.nixlore.dev>
References: <298748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298748#issuecomment-2150250484
X-GitHub-Login: cjshearer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I opened a PR for re-initializing ytmdesktop: https://github.com/NixOS/nixpkgs/pull/317309

Also, while I managed to get ytmdesktop to build from source using `nix develop`, whenever I used `nix build` I would get some strange TLS cert errors, despite passing the `NODE_EXTRA_CA_CERTS` flag. In the end, I gave up on building it from source, since I realized that with a small patch to the source code I could just extract the assets from any of the releases and reuse them everywhere (it's all just JS and bitmaps :man_shrugging:).

For anyone who cares about building it from source and investigating that TLS error, here is where I left off with that
```nix
{ lib
, cacert
, electron_29
, fetchFromGitHub
, git
, libsecret
, makeWrapper
, nodejs_20
, stdenvNoCC
, yarn-berry
}:
stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "ytmdesktop";
  version = "2.0.5";
  meta = {
    description = "A Desktop App for YouTube Music";
    homepage = "https://ytmdesktop.app/";
    license = lib.licenses.gpl3Only;
    maintainers = [ lib.maintainers.cjshearer ];
    platforms = lib.platforms.all;
    mainProgram = finalAttrs.pname;
  };

  src = fetchFromGitHub {
    owner = finalAttrs.pname;
    repo = finalAttrs.pname;
    rev = "v${finalAttrs.version}";
    hash = "sha256-Wmc7PbLdmLayIb5wbJNn7+MuMY7dEeidLCeyjUoL26I=";
    leaveDotGit = true; # ytmdesktop sources the commit hash during a build by calling `git ...` 
  };

  nativeBuildInputs = [
    electron_29
    makeWrapper
  ];

  appAsar = stdenvNoCC.mkDerivation {
    inherit (finalAttrs) src;
    name = "${finalAttrs.pname}-${finalAttrs.version}-deps";

    nativeBuildInputs = [ yarn-berry git nodejs_20 ];

    patchPhase = ''
      # we'll use whatever version yarn-berry has
      sed -i '/,\npackageManager/d' package.json

      # https://github.com/electron/electron/issues/31121
      substituteInPlace src/main/index.ts \
        --replace-fail "process.resourcesPath" "'$out/share/${finalAttrs.pname}/resources'"  
    '';

    configurePhase =
      let
        supportedArchitectures = builtins.toJSON {
          os = [ "darwin" "linux" ];
          cpu = [ "arm" "arm64" "ia32" "x64" ];
          libc = [ "glibc" "musl" ];
        };
      in
      ''
        export ELECTRON_SKIP_BINARY_DOWNLOAD="1"
        export HOME="$NIX_BUILD_TOP"
        export NODE_EXTRA_CA_CERTS="${cacert}/etc/ssl/certs/ca-bundle.crt"
        yarn config set enableGlobalCache false
        yarn config set enableInlineBuilds true
        yarn config set enableProgressBars true
        yarn config set enableTelemetry false
        yarn config set supportedArchitectures --json '${supportedArchitectures}'
        yarn config set cacheFolder $out
      '';

    buildPhase = ''
      yarn install --immutable --mode=skip-build
      yarn electron-forge package
    '';

    installPhase = ''
      cp -r out/*/{locales,resources{,.pak}} $out/share/${finalAttrs.pname}
    '';

    outputHashAlgo = "sha256";
    outputHash = "sha256-QbXeT+qsKhPAHTdACwAeg2HcWk49/xGEDBXun1tXGZq=";
    outputHashMode = "recursive";
  };

  configurePhase = ''
    runHook preConfigure

    yarn config set enableOfflineMode true
    yarn config set cacheFolder ${finalAttrs.yarnOfflineCache}
  '';

  buildPhase = ''
    yarn install --immutable --immutable-cache --mode=skip-build
    yarn electron-forge package
  '';

  installPhase = ''
    mkdir -p $out/share/${finalAttrs.pname}
    cp -r out/*/{locales,resources{,.pak}} $out/share/${finalAttrs.pname}

    makeWrapper '${lib.getExe electron_29}' $out/bin/${finalAttrs.pname} \
      --add-flags $out/share/${finalAttrs.pname}/resources/app.asar \
      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}" \
      --set-default ELECTRON_IS_DEV 0 \
      --inherit-argv0 
  '';
})
```
