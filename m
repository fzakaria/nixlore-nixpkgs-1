From: "Sumner Evans" <sumner.evans@automattic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mautrix-gmessages: init at 0.6.0
Date: Wed, 12 Feb 2025 15:54:02 +0000
Message-ID: <381491.patch.bfef815b6ec0@nixpkgs.nixlore.dev>
In-Reply-To: <381491@nixpkgs.nixlore.dev>
References: <381491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381491/commits/bfef815b6ec066f19b85444a82624f8c7015ac62
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mautrix/gmessages/releases/tag/v0.6.0
Signed-off-by: Sumner Evans <sumner.evans@automattic.com>
---
 pkgs/by-name/ma/mautrix-gmessages/package.nix | 48 +++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/ma/mautrix-gmessages/package.nix

diff --git a/pkgs/by-name/ma/mautrix-gmessages/package.nix b/pkgs/by-name/ma/mautrix-gmessages/package.nix
new file mode 100644
index 000000000000..c6b6982c555c
--- /dev/null
+++ b/pkgs/by-name/ma/mautrix-gmessages/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  olm,
+  nix-update-script,
+  testers,
+  mautrix-gmessages,
+}:
+
+buildGoModule rec {
+  pname = "mautrix-gmessages";
+  version = "0.6.0";
+
+  src = fetchFromGitHub {
+    owner = "mautrix";
+    repo = "gmessages";
+    tag = "v${version}";
+    hash = "sha256-FNjFGO/4j3kLo79oU5fsYA2/yhc9cAsAGIAQ5OJ2VPE=";
+  };
+
+  vendorHash = "sha256-QZ16R5i0I7uvQCDpa9/0Fh3jP6TEiheenRnRUXHvYIQ=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X"
+    "main.Tag=${version}"
+  ];
+
+  buildInputs = [ olm ];
+
+  doCheck = false;
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.version = testers.testVersion { package = mautrix-gmessages; };
+  };
+
+  meta = with lib; {
+    description = "Matrix-Google Messages puppeting bridge";
+    homepage = "https://github.com/mautrix/gmessages";
+    changelog = "https://github.com/mautrix/gmessages/blob/${src.rev}/CHANGELOG.md";
+    license = licenses.agpl3Only;
+    maintainers = with maintainers; [ sumnerevans ];
+    mainProgram = "mautrix-gmessages";
+  };
+}
