From: "Ryan Gibb" <ryan@freumh.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maildir-rank-addr: init at 1.3.0
Date: Thu, 11 Jan 2024 19:27:16 +0000
Message-ID: <280334.patch.1211f5b202a1@nixpkgs.nixlore.dev>
In-Reply-To: <280334@nixpkgs.nixlore.dev>
References: <280334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280334/commits/1211f5b202a1f4dab4f68b247a7a44fc37ca83b2
X-GitHub-Login: RyanGibb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/maildir-rank-addr/package.nix | 27 +++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/ma/maildir-rank-addr/package.nix

diff --git a/pkgs/by-name/ma/maildir-rank-addr/package.nix b/pkgs/by-name/ma/maildir-rank-addr/package.nix
new file mode 100644
index 000000000000..3a2d6cc56dac
--- /dev/null
+++ b/pkgs/by-name/ma/maildir-rank-addr/package.nix
@@ -0,0 +1,27 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+}:
+
+buildGoModule rec {
+  pname = "maildir-rank-addr";
+  version = "1.3.0";
+
+  src = fetchFromGitHub {
+    owner = "ferdinandyb";
+    repo = "maildir-rank-addr";
+    rev = "v${version}";
+    hash = "sha256-LABqd9FojbQUG3c0XBH5ZKsJNPTMEt3Yzn6gpYEWddc=";
+  };
+
+  vendorHash = "sha256-Mqx938j8LwM+bDnrK3V46FFy86JbVoh9Zxr/CA/egk8=";
+
+  meta = with lib; {
+    description = "Creates a ranked list of email addresses from maildir folders";
+    homepage = "https://github.com/ferdinandyb/maildir-rank-addr/";
+    maintainers = with maintainers; [ ryangibb ];
+    mainProgram = "maildir-rank-addr";
+    license = licenses.mit;
+    platforms = platforms.unix;
+  };
+}
