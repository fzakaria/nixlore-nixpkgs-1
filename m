From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bufisk: init at 0.1.0
Date: Mon, 15 Jan 2024 02:16:44 +0000
Message-ID: <281052.patch.684e0d4b773c@nixpkgs.nixlore.dev>
In-Reply-To: <281052@nixpkgs.nixlore.dev>
References: <281052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281052/commits/684e0d4b773c296175ae444181eea00e81cc82bb
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bufisk/package.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/bu/bufisk/package.nix

diff --git a/pkgs/by-name/bu/bufisk/package.nix b/pkgs/by-name/bu/bufisk/package.nix
new file mode 100644
index 000000000000..e7fefcc5fa75
--- /dev/null
+++ b/pkgs/by-name/bu/bufisk/package.nix
@@ -0,0 +1,28 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+}:
+
+buildGoModule rec {
+  pname = "bufisk";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "bufbuild";
+    repo = "bufisk";
+    rev = "v${version}";
+    hash = "sha256-pVnqvQn7jwpx6T3sS4eA29JeJdh0GrPVm0J8n2UjJTw=";
+  };
+
+  vendorHash = "sha256-iv5zIn9C56AQB87T+n5fJzm/fhBFBUObFwrlJ72A/J4=";
+
+  ldflags = [ "-s" "-w" ];
+
+  meta = with lib; {
+    homepage = "https://github.com/bufbuild/bufisk";
+    description = "A user-friendly launcher for Buf";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ aaronjheng ];
+    mainProgram = "bufisk";
+  };
+}
