From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kdePackages.kde-cli-tools: install a symlink to kdesu in bin
Date: Fri, 05 Jul 2024 10:08:19 +0000
Message-ID: <324779.patch.7ffa44e7b2cf@nixpkgs.nixlore.dev>
In-Reply-To: <324779@nixpkgs.nixlore.dev>
References: <324779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324779/commits/7ffa44e7b2cfe51a896b10cfd83636c1d912d3ca
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/plasma/kde-cli-tools/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/kde/plasma/kde-cli-tools/default.nix b/pkgs/kde/plasma/kde-cli-tools/default.nix
index cbaddad84169..778a2f197048 100644
--- a/pkgs/kde/plasma/kde-cli-tools/default.nix
+++ b/pkgs/kde/plasma/kde-cli-tools/default.nix
@@ -6,4 +6,10 @@ mkKdeDerivation {
   pname = "kde-cli-tools";
 
   extraBuildInputs = [qtsvg];
+
+  postInstall = ''
+    # install a symlink in bin so that kdesu can eventually be found in PATH
+    mkdir -p $out/bin
+    ln -s $out/libexec/kf6/kdesu $out/bin/
+  '';
 }
