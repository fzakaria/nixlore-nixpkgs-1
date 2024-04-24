From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: siyuan
Date: Wed, 24 Apr 2024 10:12:24 +0000
Message-ID: <305131.c2074599151@nixpkgs.nixlore.dev>
In-Reply-To: <305131@nixpkgs.nixlore.dev>
References: <305131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305131#issuecomment-2074599151
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got to this point:
(you need to generate your own package-lock.json)
```nix
{
  lib,
  fetchFromGitHub,
  buildGoModule,
  buildNpmPackage,
  electron,
}:

buildNpmPackage rec {
  pname = "siyuan";
  version = "3.0.11";

  src = fetchFromGitHub {
    owner = "siyuan-note";
    repo = "siyuan";
    rev = "v${version}";
    hash = "sha256-s82g5os944us85V2TBnm+HNd37vVzNjaOJYrbBrgLSI=";
  };

  kernel = buildGoModule {
    name = "${pname}-${version}-kernel";
    inherit src;
    sourceRoot = "${src.name}/kernel";
    vendorHash = "sha256-cGd8dn8Wu7mAbo7R30A2AC5wnb/wuEeqkUHWeoaJXe8=";
    # this doesn't seem to fix anything :(
    postPatch = ''
      substituteInPlace model/appearance.go \
          --replace-fail "filelock.Copy" "filelock.CopyNewtimes"
    '';
  };

  sourceRoot = "${src.name}/app";

  postPatch = ''
    ln -s ${./package-lock.json} package-lock.json
  '';

  npmDepsHash = "sha256-slSSNwtF5IvVK8hJpzesn2ipYUmIOdRdfAWDrg3GzgA=";

  env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";

  npmBuildScript = "build:desktop";

  postBuild = ''
        #--replace-fail 'asar: false' 'asar: true' \
    substituteInPlace electron-builder-linux.yml \
        --replace-fail '- target: "AppImage"' "" \
        --replace-fail '- target: "tar.gz"' '- target: "dir"'

    sed -e 1i'electronDist: ${electron}/libexec/electron' \
        -e 1i'electronVersion: ${electron.version}' \
        -i electron-builder-linux.yml

    npm run dist-linux
  '';

  installPhase = ''
    runHook preInstall

    mkdir -p $out/share/siyuan
    dir -R build/*-unpacked/
    cp -r build/*-unpacked/{locales,resources{,.pak}} $out/share/siyuan

    mkdir $out/share/siyuan/resources/kernel
    ln -s ${kernel}/bin/kernel $out/share/siyuan/resources/kernel/SiYuan-Kernel

    makeWrapper ${lib.getExe electron} $out/bin/siyuan \
        --chdir $out/share/siyuan/resources \
        --add-flags $out/share/siyuan/resources/app \
        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}" \
        --inherit-argv0

    runHook postInstall
  '';
}
```

There are several issues with it, causing it not to be able to launch.
The first is that when copying the files from the /nix/store to the workspace, it doesn't make sure to reset the permissions. I tried patching it, but the other method only resets modification times instead of permissions.

Relevant files:
- https://github.com/88250/gulu/blob/master/file.go
- https://github.com/siyuan-note/filelock/blob/main/filelock.go
- https://github.com/siyuan-note/siyuan/blob/398fdf164edfaaec2e06e601cefa24de2de05030/kernel/model/appearance.go#L45
