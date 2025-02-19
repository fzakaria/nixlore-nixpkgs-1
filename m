From: "Dom Rodriguez" <shymega@shymega.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildbox: init at 1.3.7
Date: Wed, 19 Feb 2025 18:17:30 +0000
Message-ID: <383450.patch.e8eec7ac439b@nixpkgs.nixlore.dev>
In-Reply-To: <383450@nixpkgs.nixlore.dev>
References: <383450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383450/commits/e8eec7ac439b37776f98f4ebc368067cb383a9eb
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/buildbox/package.nix | 66 ++++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/bu/buildbox/package.nix

diff --git a/pkgs/by-name/bu/buildbox/package.nix b/pkgs/by-name/bu/buildbox/package.nix
new file mode 100644
index 000000000000..eae793cf4599
--- /dev/null
+++ b/pkgs/by-name/bu/buildbox/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  bubblewrap,
+  makeBinaryWrapper,
+  cmake,
+  pkg-config,
+  ninja,
+  grpc,
+  gbenchmark,
+  gtest,
+  protobuf,
+  glog,
+  nlohmann_json,
+  zlib,
+  openssl,
+  libuuid,
+  tomlplusplus,
+  fuse3,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "buildbox";
+  version = "1.3.7";
+
+  src = fetchFromGitLab {
+    owner = "BuildGrid";
+    repo = "buildbox/buildbox";
+    tag = finalAttrs.version;
+    hash = "sha256-US0qJrKoAYR4rMmolC8jx7IpQ2PiHZy7L2bog+I3G48=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    makeBinaryWrapper
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    bubblewrap
+    fuse3
+    gbenchmark
+    glog
+    grpc
+    gtest
+    libuuid
+    nlohmann_json
+    openssl
+    protobuf
+    tomlplusplus
+    zlib
+  ];
+
+  postFixup = ''
+    makeWrapper $out/bin/buildbox-run-bubblewrap $out/bin/buildbox-run --prefix PATH : ${lib.makeBinPath [ bubblewrap ]}
+  '';
+
+  meta = {
+    description = "Set of tools for remote worker build execution";
+    homepage = "https://gitlab.com/BuildGrid/buildbox/";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ shymega ];
+  };
+})
