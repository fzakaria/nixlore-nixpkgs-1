From: "3JlOy_PYCCKUI" <3jl0y_pycckui@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] stash: init at 0.24.3
Date: Tue, 13 Feb 2024 01:22:15 +0000
Message-ID: <288428.patch.8a4bc447b1da@nixpkgs.nixlore.dev>
In-Reply-To: <288428@nixpkgs.nixlore.dev>
References: <288428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288428/commits/8a4bc447b1da5cda269a77f17b9505e6a77d4c0c
X-GitHub-Login: 3JlOy-PYCCKUi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stash/package.json | 127 +++++++++++++++++++++++++++++
 pkgs/by-name/st/stash/package.nix  | 117 ++++++++++++++++++++++++++
 pkgs/by-name/st/stash/update.sh    |  28 +++++++
 3 files changed, 272 insertions(+)
 create mode 100644 pkgs/by-name/st/stash/package.json
 create mode 100644 pkgs/by-name/st/stash/package.nix
 create mode 100755 pkgs/by-name/st/stash/update.sh

diff --git a/pkgs/by-name/st/stash/package.json b/pkgs/by-name/st/stash/package.json
new file mode 100644
index 000000000000..31b49ad355d6
--- /dev/null
+++ b/pkgs/by-name/st/stash/package.json
@@ -0,0 +1,127 @@
+{
+  "name": "stash",
+  "version": "0.1.0",
+  "private": true,
+  "homepage": "./",
+  "scripts": {
+    "start": "vite",
+    "build": "vite build",
+    "build-ci": "yarn run validate && yarn run build",
+    "validate": "yarn run lint && yarn run check && yarn run format-check",
+    "lint": "yarn run lint:js && yarn run lint:css",
+    "lint:css": "stylelint --cache \"src/**/*.scss\"",
+    "lint:js": "eslint --cache src/",
+    "check": "tsc --noEmit",
+    "format": "prettier --write . ../../graphql",
+    "format-check": "prettier --check . ../../graphql",
+    "gqlgen": "gql-gen --config codegen.yml",
+    "extract": "NODE_ENV=development extract-messages -l=en,de -o src/locale -d en --flat false 'src/**/!(*.test).tsx'"
+  },
+  "dependencies": {
+    "@ant-design/react-slick": "^1.0.0",
+    "@apollo/client": "^3.7.17",
+    "@formatjs/intl-getcanonicallocales": "^2.0.5",
+    "@formatjs/intl-locale": "^3.0.11",
+    "@formatjs/intl-numberformat": "^8.3.3",
+    "@formatjs/intl-pluralrules": "^5.1.8",
+    "@fortawesome/fontawesome-svg-core": "^6.3.0",
+    "@fortawesome/free-brands-svg-icons": "^6.3.0",
+    "@fortawesome/free-regular-svg-icons": "^6.3.0",
+    "@fortawesome/free-solid-svg-icons": "^6.3.0",
+    "@fortawesome/react-fontawesome": "^0.2.0",
+    "@silvermine/videojs-airplay": "^1.2.0",
+    "@silvermine/videojs-chromecast": "^1.4.1",
+    "apollo-upload-client": "^17.0.0",
+    "base64-blob": "^1.4.1",
+    "bootstrap": "^4.6.2",
+    "classnames": "^2.3.2",
+    "flag-icons": "^6.6.6",
+    "flexbin": "^0.2.0",
+    "formik": "^2.4.5",
+    "graphql": "^16.8.1",
+    "graphql-tag": "^2.12.6",
+    "graphql-ws": "^5.11.3",
+    "i18n-iso-countries": "^7.5.0",
+    "intersection-observer": "^0.12.2",
+    "localforage": "^1.10.0",
+    "lodash-es": "^4.17.21",
+    "mousetrap": "^1.6.5",
+    "mousetrap-pause": "^1.0.0",
+    "normalize-url": "^4.5.1",
+    "react": "^17.0.2",
+    "react-bootstrap": "^1.6.6",
+    "react-datepicker": "^4.10.0",
+    "react-dom": "^17.0.2",
+    "react-helmet": "^6.1.0",
+    "react-intl": "^6.2.8",
+    "react-photo-gallery": "^8.0.0",
+    "react-remark": "^2.1.0",
+    "react-router-bootstrap": "^0.25.0",
+    "react-router-dom": "^5.3.4",
+    "react-router-hash-link": "^2.4.3",
+    "react-select": "^5.7.0",
+    "remark-gfm": "^1.0.0",
+    "resize-observer-polyfill": "^1.5.1",
+    "slick-carousel": "^1.8.1",
+    "string.prototype.replaceall": "^1.0.7",
+    "thehandy": "^1.0.3",
+    "ua-parser-js": "^1.0.34",
+    "universal-cookie": "^4.0.4",
+    "video.js": "^7.21.3",
+    "videojs-abloop": "^1.2.0",
+    "videojs-contrib-dash": "^5.1.1",
+    "videojs-mobile-ui": "^0.8.0",
+    "videojs-seek-buttons": "^3.0.1",
+    "videojs-vr": "1.8.0",
+    "videojs-vtt.js": "^0.15.4",
+    "yup": "^1.3.2"
+  },
+  "devDependencies": {
+    "@babel/core": "^7.20.12",
+    "@graphql-codegen/cli": "^3.0.0",
+    "@graphql-codegen/time": "^4.0.0",
+    "@graphql-codegen/typescript": "^3.0.0",
+    "@graphql-codegen/typescript-operations": "^3.0.0",
+    "@graphql-codegen/typescript-react-apollo": "^3.3.7",
+    "@types/apollo-upload-client": "^17.0.2",
+    "@types/lodash-es": "^4.17.6",
+    "@types/mousetrap": "^1.6.11",
+    "@types/node": "^18.13.0",
+    "@types/react": "^17.0.53",
+    "@types/react-datepicker": "^4.10.0",
+    "@types/react-dom": "^17.0.19",
+    "@types/react-helmet": "^6.1.6",
+    "@types/react-router-bootstrap": "^0.24.5",
+    "@types/react-router-hash-link": "^2.4.5",
+    "@types/three": "^0.154.0",
+    "@types/ua-parser-js": "^0.7.36",
+    "@types/video.js": "^7.3.51",
+    "@types/videojs-mobile-ui": "^0.8.0",
+    "@types/videojs-seek-buttons": "^2.1.0",
+    "@typescript-eslint/eslint-plugin": "^5.52.0",
+    "@typescript-eslint/parser": "^5.52.0",
+    "@vitejs/plugin-legacy": "^4.0.1",
+    "@vitejs/plugin-react": "^3.1.0",
+    "eslint": "^8.34.0",
+    "eslint-config-airbnb": "^19.0.4",
+    "eslint-config-airbnb-typescript": "^17.0.0",
+    "eslint-config-prettier": "^8.6.0",
+    "eslint-plugin-import": "^2.27.5",
+    "eslint-plugin-jsx-a11y": "^6.7.1",
+    "eslint-plugin-react": "^7.32.2",
+    "eslint-plugin-react-hooks": "^4.6.0",
+    "extract-react-intl-messages": "^4.1.1",
+    "postcss": "^8.4.31",
+    "postcss-scss": "^4.0.6",
+    "prettier": "^2.8.4",
+    "sass": "^1.58.1",
+    "stylelint": "^15.10.1",
+    "stylelint-order": "^6.0.2",
+    "terser": "^5.9.0",
+    "ts-node": "^10.9.1",
+    "typescript": "~4.8.4",
+    "vite": "^4.1.5",
+    "vite-plugin-compression": "^0.5.1",
+    "vite-tsconfig-paths": "^4.0.5"
+  }
+}
diff --git a/pkgs/by-name/st/stash/package.nix b/pkgs/by-name/st/stash/package.nix
new file mode 100644
index 000000000000..40a32534c2b0
--- /dev/null
+++ b/pkgs/by-name/st/stash/package.nix
@@ -0,0 +1,117 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, mkYarnPackage
+, fetchYarnDeps
+, buildGoModule
+, darwin
+, makeWrapper
+, ffmpeg-full
+, vips
+}:
+
+let
+  pname = "stash";
+  version = "0.24.3";
+
+  # these hashes can be updated by update.sh
+  gitHash = "aeb68a58";
+  srcHash = "sha256-5JmxPNf2/A00VUO94k3MoB+28VmY/ejLAa56JQsiVRc=";
+  yarnHash = "sha256-yyc9M5sLVygk9KoP7mIlpsJGzbhXJwHYuUZG0MlV5MM=";
+
+  src = fetchFromGitHub {
+    owner = "stashapp";
+    repo = pname;
+    rev = "v${version}";
+    hash = srcHash;
+  };
+  uiSrc = "${src}/ui/v2.5";
+
+  ui = mkYarnPackage {
+    inherit version;
+    pname = "${pname}-ui";
+    src = uiSrc;
+
+    packageJSON = ./package.json;
+
+    offlineCache = fetchYarnDeps {
+      yarnLock = "${uiSrc}/yarn.lock";
+      hash = yarnHash;
+    };
+
+    postPatch = ''
+      substituteInPlace codegen.yml \
+        --replace "../../graphql/" "${src}/graphql/"
+    '';
+
+    configurePhase = ''
+      ln -s $node_modules node_modules
+    '';
+
+    buildPhase = ''
+      runHook preBuild
+
+      export HOME=$(mktemp -d)
+      export VITE_APP_DATE="1970-01-01 00:00:00"
+      export VITE_APP_GITHASH=${gitHash}
+      export VITE_APP_STASH_VERSION=v${version}
+      export VITE_APP_NOLEGACY=true
+
+      yarn --offline run gqlgen
+      yarn --offline build
+      mv build $out
+
+      runHook postBuild
+    '';
+
+    distPhase = "true";
+    dontInstall = true;
+    dontFixup = true;
+  };
+in
+buildGoModule {
+  inherit pname version src;
+
+  vendorHash = "sha256-GdVNf3o1MFDRYgR3MLpNCU605Bdmz8QBIII4JcDkTGY=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X 'github.com/stashapp/stash/internal/build.buildstamp=1970-01-01 00:00:00'"
+    "-X 'github.com/stashapp/stash/internal/build.githash=${gitHash}'"
+    "-X 'github.com/stashapp/stash/internal/build.version=v${version}'"
+    "-X 'github.com/stashapp/stash/internal/build.officialBuild=true'"
+  ];
+  tags = [ "sqlite_stat4" ];
+
+  subPackages = [ "cmd/stash" ];
+
+  buildInputs = lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [ Cocoa WebKit ]);
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  preBuild = ''
+    cp -a ${ui} ui/v2.5/build
+
+    # `go mod tidy` requires internet access and does nothing
+    echo "skip_mod_tidy: true" >> gqlgen.yml
+
+    # remove `-trimpath` fron `GOFLAGS` because `gqlgen` does not work with it
+    GOFLAGS="''${GOFLAGS/-trimpath/}" go generate ./cmd/stash
+  '';
+
+  postFixup = ''
+    wrapProgram $out/bin/stash --prefix PATH : "${lib.makeBinPath [ ffmpeg-full vips ]}"
+  '';
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "An organizer for your porn, written in Go.";
+    homepage = "https://stashapp.cc/";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [ _3JlOy-PYCCKUi ];
+    platforms = lib.platforms.all;
+    mainProgram = "stash";
+  };
+}
diff --git a/pkgs/by-name/st/stash/update.sh b/pkgs/by-name/st/stash/update.sh
new file mode 100755
index 000000000000..c2061eb35fc1
--- /dev/null
+++ b/pkgs/by-name/st/stash/update.sh
@@ -0,0 +1,28 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl prefetch-yarn-deps nix-prefetch-github
+
+set -euo pipefail
+pushd "$(dirname "${BASH_SOURCE[0]}")"
+
+latest=$(curl -s https://api.github.com/repos/stashapp/stash/tags | jq '.[0]')
+version="$(expr $(echo $latest | jq -r .name) : 'v\(.*\)')"
+gitHash="$(echo $latest | jq -r '.commit.sha' | cut -c1-8)"
+
+srcHash=$(nix-prefetch-github stashapp stash --rev v${version} | jq -r .hash)
+
+curl -s "https://raw.githubusercontent.com/stashapp/stash/v${version}/ui/v2.5/yarn.lock" --output yarn.lock
+yarnHash=$(prefetch-yarn-deps yarn.lock)
+yarnHash=$(nix hash to-sri --type sha256 "$yarnHash")
+rm -f yarn.lock
+
+echo "version = \"$version\";"
+echo "gitHash = \"$gitHash\";"
+echo "srcHash = \"$srcHash\";"
+echo "yarnHash = \"$yarnHash\";"
+
+sed -i -E -e "s#version = \".*\"#version = \"$version\"#" package.nix
+sed -i -E -e "s#gitHash = \".*\"#gitHash = \"$gitHash\"#" package.nix
+sed -i -E -e "s#srcHash = \".*\"#srcHash = \"$srcHash\"#" package.nix
+sed -i -E -e "s#yarnHash = \".*\"#yarnHash = \"$yarnHash\"#" package.nix
+
+curl -s "https://raw.githubusercontent.com/stashapp/stash/v${version}/ui/v2.5/package.json" --output package.json
