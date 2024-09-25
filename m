From: "beardhatcode" <beardhatcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nextcloud: add recognize app
Date: Wed, 25 Sep 2024 08:03:28 +0000
Message-ID: <333545.c2373353427@nixpkgs.nixlore.dev>
In-Reply-To: <333545@nixpkgs.nixlore.dev>
References: <333545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333545#issuecomment-2373353427
X-GitHub-Login: beardhatcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yea, I think that should be possible. I'd like to first get the tfjs node thing working. Because atm, what I have looks horrible, and it does not even work:

```nix
{
  stdenv,
  fetchurl,
  lib,
  nodejs,
  python311,
  python311Packages,

  util-linux, # needed?
  ...
}:
stdenv.mkDerivation rec {
  pname = "nextcloud-app-recognise";
  version = "6.0.1";

  srcs = [
    (fetchurl {
      inherit version;
      url = "https://github.com/nextcloud/recognize/releases/download/v${version}/recognize-${version}.tar.gz";
      hash = "sha256-HQHfcQY2N6INLfaLDWbWn0SSzvkSZqL0rPl2koqej6c=";
    })

    (fetchurl {
      inherit version;
      url = "https://github.com/nextcloud/recognize/archive/refs/tags/v${version}.tar.gz";
      hash = "sha256-4iJVKz/HfzIUouiOK/NUkJUm4+p9meVptQwJ4OG1JaU=";
    })
    (fetchurl {
      inherit version;
      url = "https://storage.googleapis.com/tensorflow/libtensorflow/libtensorflow-cpu-linux-x86_64-2.9.1.tar.gz";
      hash = "sha256-f1ENJUbj214QsdEZRjaJAD1YeEKJKtPJW8pRz4KCAXM=";
    })
    (fetchurl {
      inherit version;
      url = "https://nodejs.org/download/release/v20.15.1/node-v20.15.1-headers.tar.gz";
      hash = "sha256-jCMFxt9dFFJeBxHw2jgpVgCYffTCcQxzjAFACGKhdrQ=";
    })

  ];

  unpackPhase = ''
    tar -xzpf "${builtins.elemAt srcs 0}" recognize;
    tar -xzpf "${builtins.elemAt srcs 1}" recognize-${version}/models;
    mv recognize-${version}/models recognize
    #cd recognize/node_modules/@tensorflow/tfjs-node/deps
    #tar -xzpf "${builtins.elemAt srcs 2}"
    #cd -
    cd recognize/node_modules/@tensorflow/tfjs-node/lib
    tar -xzpf "${builtins.elemAt srcs 3}"
    cd -

    # recognize/node_modules/@tensorflow/tfjs-node/deps/lib/libtensorflow.so.2.9.1

  '';

  buildInputs = [
    nodejs
    nodejs.pkgs.node-pre-gyp
    nodejs.pkgs.node-gyp
    python311
    util-linux
  ];
  buildPhase = ''
    mkdir tmphome
    export HOME="$(realpath tmphome)"
    sed -i "/'node_binary'/s:'""':'${nodejs}/bin/node':" recognize/lib/Service/SettingsService.php
    cd recognize
    set -x
    #ln -sf -t node_modules/@tensorflow/tfjs-node/deps ${python311Packages.tensorflow}/*
    ls node_modules/@tensorflow/tfjs-node/deps
    export CPPFLAGS="-I${nodejs}/include/node -Ideps/include -I${python311Packages.tensorflow}/lib/python3.11/site-packages/tensorflow/include"
    cd node_modules/@tensorflow/tfjs-node
    echo "===="
    ls deps/include
    echo "===="
    node-pre-gyp install --prefer-offline --build-from-source --nodedir=${nodejs}/include/node
    cd -
    #npm rebuild --prefer-offline @tensorflow/tfjs-node --build-addon-from-source
    ${nodejs}/bin/node src/test_libtensorflow.js
    set +x
    exit 1
    cd -
  '';
  installPhase = ''
    set -x
    approot="$(dirname $(dirname $(find -path '*/appinfo/info.xml' | head -n 1)))"
    if [ -d "$approot" ];
    then
      mv "$approot/" $out
      chmod -R a-w $out
    fi
  '';

  meta = with lib; {
    license = licenses.agpl3Only;
    maintainers = with maintainers; [ beardhatcode ];
    longDescription = ''
      Nextcloud app that does Smart media tagging and face recognition with on-premises machine learning models.
      This app goes through your media collection and adds fitting tags, automatically categorizing your photos and music.
    '';
    homepage = "https://apps.nextcloud.com/apps/recognize";
  };
}
```
