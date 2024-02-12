From: "Arik Grahl" <a.grahl@syseleven.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gocover-cobertura: init at 1.2.0
Date: Mon, 12 Feb 2024 14:47:52 +0000
Message-ID: <288304.patch.450a30b464ea@nixpkgs.nixlore.dev>
In-Reply-To: <288304@nixpkgs.nixlore.dev>
References: <288304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288304/commits/450a30b464ead5f5839f7254dfb96b7eaa75eed9
X-GitHub-Login: arikgrahl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gocover-cobertura/package.nix | 28 +++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/go/gocover-cobertura/package.nix

diff --git a/pkgs/by-name/go/gocover-cobertura/package.nix b/pkgs/by-name/go/gocover-cobertura/package.nix
new file mode 100644
index 000000000000..d2329de415ac
--- /dev/null
+++ b/pkgs/by-name/go/gocover-cobertura/package.nix
@@ -0,0 +1,28 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+}:
+
+buildGoModule rec {
+  pname = "gocover-cobertura";
+  version = "1.2.0";
+
+  src = fetchFromGitHub {
+    owner = "boumenot";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-nbwqfObU1tod5gWa9UbhmS6CpLLilvFyvNJ6XjeR8Qc=";
+  };
+
+  vendorHash = null;
+
+  ldflags = [ "-s" "-w" ];
+
+  meta = with lib; {
+    description = "Simple helper tool for generating XML output in Cobertura format for CIs like Jenkins and others from `go tool cover` output.";
+    homepage = "https://github.com/boumenot/gocover-cobertura";
+    license = licenses.mit;
+    maintainers = with maintainers; [ arikgrahl ];
+    mainProgram = "gocover-cobertura";
+  };
+}
