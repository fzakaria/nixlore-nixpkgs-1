From: "Julien Moutinho" <julm+nixpkgs@sourcephile.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kernel-hardening-checker: init at 0.6.6
Date: Thu, 18 Apr 2024 18:56:00 +0000
Message-ID: <305123.patch.a773973bfbcf@nixpkgs.nixlore.dev>
In-Reply-To: <305123@nixpkgs.nixlore.dev>
References: <305123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305123/commits/a773973bfbcf91573f94abbc299bc83e1867cccb
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kernel-hardening-checker/default.nix      | 25 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/tools/security/kernel-hardening-checker/default.nix

diff --git a/pkgs/tools/security/kernel-hardening-checker/default.nix b/pkgs/tools/security/kernel-hardening-checker/default.nix
new file mode 100644
index 000000000000..752dc5574f0c
--- /dev/null
+++ b/pkgs/tools/security/kernel-hardening-checker/default.nix
@@ -0,0 +1,25 @@
+{ lib
+, fetchFromGitHub
+, python3Packages
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "kernel-hardening-checker";
+  version = "0.6.6";
+
+  src = fetchFromGitHub {
+    owner = "a13xp0p0v";
+    repo = pname;
+    rev = "refs/tags/v${version}";
+    hash = "sha256-xpVazB9G0cdc0GglGpna80EWHZXfTd5mc5mTvvvoPfE=";
+  };
+
+  meta = with lib; {
+    description = "A tool for checking the security hardening options of the Linux kernel";
+    mainProgram = "kernel-hardening-checker";
+    homepage = "https://github.com/a13xp0p0v/kernel-hardening-checker";
+    changelog = "https://github.com/a13xp0p0v/kernel-hardening-checker/releases/tag/v${version}";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ julm ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c8a043b42643..b5ef4c194ded 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10238,6 +10238,8 @@ with pkgs;
 
   jump = callPackage ../tools/system/jump { };
 
+  kernel-hardening-checker = callPackage ../tools/security/kernel-hardening-checker {};
+
   latex2html = callPackage ../tools/misc/latex2html { };
 
   lazycli = callPackage ../tools/misc/lazycli { };
