From: "Tasia Iso" <tasiaiso@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tildefriends: init at 0.0.17
Date: Mon, 08 Apr 2024 18:08:04 +0000
Message-ID: <302628.patch.a16ad4a96dec@nixpkgs.nixlore.dev>
In-Reply-To: <302628@nixpkgs.nixlore.dev>
References: <302628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302628/commits/a16ad4a96dec7c6f807be21d98150a1805062ab0
X-GitHub-Login: tasiaiso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tildefriends/package.nix | 47 ++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/ti/tildefriends/package.nix

diff --git a/pkgs/by-name/ti/tildefriends/package.nix b/pkgs/by-name/ti/tildefriends/package.nix
new file mode 100644
index 000000000000..2cc95db79fec
--- /dev/null
+++ b/pkgs/by-name/ti/tildefriends/package.nix
@@ -0,0 +1,47 @@
+{ lib
+, stdenv
+, fetchFromGitea
+, gnumake
+, openssl
+, which
+}:
+
+stdenv.mkDerivation rec {
+  pname = "tildefriends";
+  version = "0.0.17";
+
+  src = fetchFromGitea {
+    domain = "dev.tildefriends.net";
+    owner = "cory";
+    repo = "tildefriends";
+    rev = "v${version}";
+    hash = "sha256-Wc9MvafA2rPmjnRvmMB3qmRyDQNhF688weKItHw3E8I=";
+  };
+
+  nativeBuildInputs = [
+    gnumake
+    openssl
+    which
+  ];
+
+  buildPhase = ''
+    make -j $NIX_BUILD_CORES release
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+
+    cp -r out/release/* $out/bin
+  '';
+
+  doCheck = false;
+
+  meta = {
+    homepage = "https://tildefriends.net";
+    description = "Make apps and friends from the comfort of your web browser.";
+    mainProgram = "tildefriends";
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [ tasiaiso ];
+    platforms = lib.platforms.all;
+  };
+}
