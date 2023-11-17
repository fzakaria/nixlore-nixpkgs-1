From: "Jonathan Zielinski" <jozi@dbc.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] opensearch-dashboards: init at 2.11.0
Date: Fri, 17 Nov 2023 08:44:59 +0000
Message-ID: <268062.patch.0cc29e97fb5d@nixpkgs.nixlore.dev>
In-Reply-To: <268062@nixpkgs.nixlore.dev>
References: <268062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268062/commits/0cc29e97fb5db5410cc132e992b11539b6a11849
X-GitHub-Login: 0z13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../op/opensearch-dashboards/package.nix      | 36 +++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/op/opensearch-dashboards/package.nix

diff --git a/pkgs/by-name/op/opensearch-dashboards/package.nix b/pkgs/by-name/op/opensearch-dashboards/package.nix
new file mode 100644
index 000000000000..a87f378b3b60
--- /dev/null
+++ b/pkgs/by-name/op/opensearch-dashboards/package.nix
@@ -0,0 +1,36 @@
+{ lib
+, stdenv
+, makeWrapper
+, fetchurl
+, nodejs
+, coreutils
+, which
+}:
+
+stdenv.mkDerivation rec {
+  pname = "opensearch-dashboards";
+  version = "2.11.0";
+
+  src = fetchurl {
+    url = "https://artifacts.opensearch.org/releases/bundle/${pname}/${version}/${pname}-${version}-linux-x64.tar.gz";
+    sha512 = "sha512-HREIKoWmLDAag1tBU0ZyuPlni8LgxB0Xjpdnra/McP7NIAVR3xo4HulSYn+FcUDK6Sp1nVoJNO9fxxF4M1a71A==";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    mkdir -p $out/libexec/${pname} $out/bin
+    mv * $out/libexec/${pname}/
+    rm -r $out/libexec/${pname}/node
+    makeWrapper $out/libexec/${pname}/bin/${pname} $out/bin/${pname} \
+      --prefix PATH : "${lib.makeBinPath [ nodejs coreutils which ]}"
+    sed -i 's@NODE=.*@NODE=${nodejs}/bin/node@' $out/libexec/${pname}/bin/${pname}
+  '';
+
+  meta = with lib; {
+    description = "Visualize logs and time-stamped data";
+    homepage = "https://opensearch.org/docs/latest/dashboards/index/";
+    maintainers = with lib.maintainers; [ _0z13 ];
+  };
+}
+
