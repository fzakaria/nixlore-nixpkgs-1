From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flarectl: init at 0.80.0
Date: Sun, 29 Oct 2023 03:52:02 +0000
Message-ID: <264090.patch.673be3eed6e9@nixpkgs.nixlore.dev>
In-Reply-To: <264090@nixpkgs.nixlore.dev>
References: <264090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264090/commits/673be3eed6e919d9079614ec2141f1d06d36a30e
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Flarectl is a CLI application for interacting with a Cloudflare account.
---
 pkgs/by-name/fl/flarectl/package.nix | 31 ++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/fl/flarectl/package.nix

diff --git a/pkgs/by-name/fl/flarectl/package.nix b/pkgs/by-name/fl/flarectl/package.nix
new file mode 100644
index 000000000000..4fbec1a01ab3
--- /dev/null
+++ b/pkgs/by-name/fl/flarectl/package.nix
@@ -0,0 +1,31 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+}:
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
+  subPackages = [ "cmd/flarectl" ];
+
+  ldflags = [ "-s" "-w" ];
+
+  meta = with lib; {
+    description = "CLI application for interacting with a Cloudflare account";
+    homepage = "https://github.com/cloudflare/cloudflare-go";
+    changelog = "https://github.com/cloudflare/cloudflare-go/blob/${src.rev}/CHANGELOG.md";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ jmbaur ];
+    mainProgram = "flarectl";
+  };
+}
