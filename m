From: "Nathaniel Brough" <nathaniel.brough@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] criticality_score: init at version v2.0.2
Date: Thu, 30 Nov 2023 17:32:49 +0000
Message-ID: <271236.patch.51892683d215@nixpkgs.nixlore.dev>
In-Reply-To: <271236@nixpkgs.nixlore.dev>
References: <271236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271236/commits/51892683d215a4ea7eb33b85d4dd51919577a246
X-GitHub-Login: nathaniel-brough
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/criticality_score/package.nix | 34 +++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/cr/criticality_score/package.nix

diff --git a/pkgs/by-name/cr/criticality_score/package.nix b/pkgs/by-name/cr/criticality_score/package.nix
new file mode 100644
index 000000000000..fb20e1497ce3
--- /dev/null
+++ b/pkgs/by-name/cr/criticality_score/package.nix
@@ -0,0 +1,34 @@
+{ buildGoModule
+, fetchFromGitHub
+, lib
+}:
+
+buildGoModule rec {
+  pname = "criticality_score";
+  version = "2.0.2";
+
+  src = fetchFromGitHub {
+    owner = "ossf";
+    repo = "criticality_score";
+    rev = "v${version}";
+    hash = "sha256-w6IRJJX0xxpoirpuMw7oCv55WFqZ+oopvVo6CP/oPL0=";
+  };
+
+  proxyVendor = true;
+  subPackages = [
+    "cmd/collect_signals"
+    "cmd/criticality_score"
+    "cmd/csv_transfer"
+    "cmd/enumerate_github"
+    "cmd/scorer"
+  ];
+  vendorHash = "sha256-I0LpmNBRn18cMVoOroH/ITaonvgbQak67RguSsYxCNY=";
+
+  meta = with lib; {
+    description = "Gives criticality score for an open source project";
+    homepage = "https://github.com/ossf/criticality_score";
+    changelog = "https://github.com/ossf/criticality_score/releases/tag/v${version}";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ nathanielbrough ];
+  };
+}
