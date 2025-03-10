From: "sandptel" <sandeeppatel626735@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trawl: init at 0.2.5
Date: Mon, 10 Mar 2025 10:20:42 +0000
Message-ID: <388656.patch.d0bb787cfda0@nixpkgs.nixlore.dev>
In-Reply-To: <388656@nixpkgs.nixlore.dev>
References: <388656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388656/commits/d0bb787cfda02ff194a4f57f37026b6acad800c4
X-GitHub-Login: sandptel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trawl/package.nix | 42 +++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/tr/trawl/package.nix

diff --git a/pkgs/by-name/tr/trawl/package.nix b/pkgs/by-name/tr/trawl/package.nix
new file mode 100644
index 000000000000..d086e960d73c
--- /dev/null
+++ b/pkgs/by-name/tr/trawl/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  gcc,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "trawl";
+  version = "0.2.5";
+
+  src = fetchFromGitHub {
+    owner = "regolith-linux";
+    repo = "trawl";
+    rev = "v${version}";
+    hash = "sha256-QXUOh73N1lcvnWlRdqtyMioJSVTxVhLVliyzArVRaVc=";
+  };
+
+  cargoHash = "sha256-5kDWFJ6kmzrs5U1uOfmGTLE+z8DGcS+BIv8ZIUU4StA=";
+
+  postPatch = ''
+    substituteInPlace trawldb/src/{lib,parser}.rs \
+    --replace "/usr/bin/cpp" "${lib.getExe' gcc "cpp"}"
+    substituteInPlace trawld/src/{lib,parser,tests}.rs \
+    --replace "/usr/bin/cpp" "${lib.getExe' gcc "cpp"}"
+  '';
+
+  doCheck = false;
+
+  postInstall = ''
+    mkdir -p $out/lib/systemd/user
+    install -Dm644 trawld/trawld.service $out/lib/systemd/user/trawld.service
+  '';
+
+  meta = {
+    description = "";
+    homepage = "https://github.com/regolith-linux/trawl";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ ];
+    mainProgram = "trawl";
+  };
+}
