From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] metadata: init at 0.1.9
Date: Thu, 27 Jun 2024 00:16:18 +0000
Message-ID: <322773.c2192826509@nixpkgs.nixlore.dev>
In-Reply-To: <322773@nixpkgs.nixlore.dev>
References: <322773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322773#issuecomment-2192826509
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried playing around with this, here is a working package:
```nix
{ clang
, libclang
, stdenv
, lib
, fetchFromGitHub
, pkg-config
, ffmpeg_7
, rustPlatform
, asciidoc
, glib
, llvmPackages
}:
rustPlatform.buildRustPackage rec {
  pname = "metadata";
  version = "0.1.9";

  src = fetchFromGitHub {
    owner = "zmwangx";
    repo = pname;
    rev = "v${version}";
    hash = "sha256-OFWdCV9Msy/mNaSubqoJi4tBiFqL7RuWWQluSnKe4fU=";
  };

  cargoHash = "sha256-F5jXS/W600nbQtu1FD4+DawrFsO+5lJjvAvTiFKT840=";

  nativeBuildInputs = [
    pkg-config
    asciidoc
    clang
    libclang.lib
    llvmPackages.libcxxClang
    clang
  ];

  postBuildHook = "a2x --doctype manpage --format manpage man/metadata.1.adoc";
  postInstallHook = ''
    mkdir -p $out/share/man
    cp man/metadata.1 $out/share/man/
  '';

  buildInputs = [
    ffmpeg_7
    clang
    glib
    llvmPackages.libclang
    stdenv.cc.libc
  ];

  env.LIBCLANG_PATH = "${libclang.lib}/lib";
  env.FFMPEG_DIR = ffmpeg_7.dev;

  meta = {
    description = "Media file metadata for human consumption";
    longDescription = ''
      metadata is a media metadata parser and formatter designed for human consumption.
      Powered by FFmpeg.
    '';
    maintainers = with lib.maintainers; [ clevor ];
    license = lib.licenses.mit;
    homepage = "https://github.com/zmwangx/metadata";
    platforms = lib.platforms.linux;
    mainProgram = "metadata";
  };
}

```

ffmpeg version 7 is explicitely needed for the compilation because of this issue which has to be fixed upstream: https://github.com/zmwangx/metadata/issues/9
