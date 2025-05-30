From: "MikeHorn-git" <MikeHornProton@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] timeliner: init at 0-unstable-2024-08-05
Date: Fri, 30 May 2025 16:54:30 +0000
Message-ID: <412417.patch.dafd0230ce99@nixpkgs.nixlore.dev>
In-Reply-To: <412417@nixpkgs.nixlore.dev>
References: <412417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412417/commits/dafd0230ce998e101bbc492a03d8164e74aabed4
X-GitHub-Login: MikeHorn-git
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/timeliner/package.nix | 30 +++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/ti/timeliner/package.nix

diff --git a/pkgs/by-name/ti/timeliner/package.nix b/pkgs/by-name/ti/timeliner/package.nix
new file mode 100644
index 000000000000..aafde2daaed0
--- /dev/null
+++ b/pkgs/by-name/ti/timeliner/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+}:
+
+buildGoModule {
+  pname = "timeliner";
+  version = "0-unstable-2024-08-05";
+  vendorHash = "sha256-m/VyKp0mTLAhjLJIhKBYGauavzk09SYlO94SwuQ2icw=";
+
+  src = fetchFromGitHub {
+    owner = "airbus-cert";
+    repo = "timeliner";
+    rev = "a41292eec4bb99e5c253343b4e426dee1858906c";
+    hash = "sha256-KwYguwCNSE1elKbyiWFf6nuRs67GVAxEMAPsQJSU1PE=";
+  };
+
+  postInstall = ''
+    mv $out/bin/main $out/bin/timeliner
+  '';
+
+  meta = {
+    description = "Rewrite of mactime, a bodyfile reader";
+    homepage = "https://github.com/airbus-cert/timeliner";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ mikehorn ];
+    mainProgram = "timeliner";
+  };
+}
