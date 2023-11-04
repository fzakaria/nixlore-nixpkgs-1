From: "Sibi Prabakaran" <sibi@psibi.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flarectl: init at 0.80.0
Date: Sat, 04 Nov 2023 04:00:40 +0000
Message-ID: <265379.patch.10f337e3b868@nixpkgs.nixlore.dev>
In-Reply-To: <265379@nixpkgs.nixlore.dev>
References: <265379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265379/commits/10f337e3b868832cddd3d5e67ba560a276c3d925
X-GitHub-Login: psibi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flarectl/package.nix | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)
 create mode 100644 pkgs/by-name/fl/flarectl/package.nix

diff --git a/pkgs/by-name/fl/flarectl/package.nix b/pkgs/by-name/fl/flarectl/package.nix
new file mode 100644
index 000000000000..7b73cec5dba8
--- /dev/null
+++ b/pkgs/by-name/fl/flarectl/package.nix
@@ -0,0 +1,24 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "flarectl";
+  version = "0.80.0";
+
+  src = fetchFromGitHub {
+    owner = "cloudflare";
+    repo = "cloudflare-go";
+    rev = "v${version}";
+    hash = "sha256-Dks5tF+mHVmtj8Uh8eK50ZPZTW8p65Da08EHUnLfF7g=";
+  };
+
+  vendorHash = "sha256-gQxHJNPLVcnilMIv4drDCcQ8QJCyuZ6vejsuo0elIPw=";
+
+  subPackages = ["cmd/flarectl"];
+
+  meta = with lib; {
+    description = "A CLI application for interacting with a Cloudflare account. (official)";
+    homepage = "https://github.com/cloudflare/cloudflare-go";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ psibi ];
+  };
+}
