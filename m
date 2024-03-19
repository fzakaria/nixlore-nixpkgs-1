From: "Sumner Evans" <me@sumnerevans.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mautrix-slack: init at a9ba2f9249bdc5df69a1349122d1769e7e48c9e1
Date: Tue, 19 Mar 2024 16:53:41 +0000
Message-ID: <297221.patch.548d43e7c2be@nixpkgs.nixlore.dev>
In-Reply-To: <297221@nixpkgs.nixlore.dev>
References: <297221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297221/commits/548d43e7c2be0a60b4dd3b3779c190f25aefbf21
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sumner Evans <me@sumnerevans.com>
---
 pkgs/by-name/ma/mautrix-slack/package.nix | 28 +++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/ma/mautrix-slack/package.nix

diff --git a/pkgs/by-name/ma/mautrix-slack/package.nix b/pkgs/by-name/ma/mautrix-slack/package.nix
new file mode 100644
index 000000000000..8ca401057a26
--- /dev/null
+++ b/pkgs/by-name/ma/mautrix-slack/package.nix
@@ -0,0 +1,28 @@
+{ lib, fetchFromGitHub, buildGoModule, olm }:
+
+buildGoModule {
+  pname = "mautrix-slack";
+  version = "unstable-2024-03-19";
+
+  src = fetchFromGitHub {
+    owner = "mautrix";
+    repo = "slack";
+    rev = "a9ba2f9249bdc5df69a1349122d1769e7e48c9e1";
+    hash = "sha256-NE/YsiYm6t/6LNilATIvk0CcOFiQAqgw533WyhMZgvQ=";
+  };
+
+  buildInputs = [ olm ];
+
+  vendorHash = "sha256-FL0wObZIvGV9V7pLmrxTILQ/TGEMSH8/2wFPlu6idcA=";
+
+  # There are no tests in mautrix-slack.
+  doCheck = false;
+
+  meta = with lib; {
+    homepage = "https://github.com/mautrix/slack";
+    description = " A Matrix-Slack puppeting bridge";
+    license = licenses.agpl3Plus;
+    maintainers = with maintainers; [ sumnerevans ];
+    mainProgram = "mautrix-slack";
+  };
+}
