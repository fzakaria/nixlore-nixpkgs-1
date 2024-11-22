From: "Gabe Dunn" <gabe@gabedunn.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vuetorrent: init at 2.18.0
Date: Fri, 22 Nov 2024 00:32:42 +0000
Message-ID: <358030.patch.5021abb7ecd3@nixpkgs.nixlore.dev>
In-Reply-To: <358030@nixpkgs.nixlore.dev>
References: <358030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358030/commits/5021abb7ecd3ee64bf5d4a435a9a3e5db205489a
X-GitHub-Login: redxtech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vu/vuetorrent/package.nix | 40 ++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/vu/vuetorrent/package.nix

diff --git a/pkgs/by-name/vu/vuetorrent/package.nix b/pkgs/by-name/vu/vuetorrent/package.nix
new file mode 100644
index 000000000000..f49cfdc3e4fc
--- /dev/null
+++ b/pkgs/by-name/vu/vuetorrent/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildNpmPackage rec {
+  pname = "vuetorrent";
+  version = "2.18.0";
+
+  src = fetchFromGitHub {
+    owner = "VueTorrent";
+    repo = "VueTorrent";
+    tag = "v${version}";
+    hash = "sha256-n5CtVNowGUsIHdxpnXmtXLpjwRfIoRoOr7Gh7PUE0ck=";
+  };
+
+  npmDepsHash = "sha256-PfnZ61m8VulRm18R3aqnIPrCXAy0DOOCUPIgr2eFrbk=";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share
+    cp -r vuetorrent $out/share/vuetorrent
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Full-featured BitTorrent client written in Vue";
+    homepage = "https://github.com/VueTorrent/VueTorrent";
+    changelog = "https://github.com/VueTorrent/VueTorrent/releases/tag/${src.tag}";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ redxtech ];
+  };
+}
