From: "NewDawn0" <newdawn.v0.0+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/20] Add notify package
Date: Fri, 13 Dec 2024 17:37:35 +0000
Message-ID: <364975.patch.e9eeea3b3853@nixpkgs.nixlore.dev>
In-Reply-To: <364975@nixpkgs.nixlore.dev>
References: <364975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364975/commits/e9eeea3b38531d1bb63625f317f24b3d9b955542
X-GitHub-Login: NewDawn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Send notifications and forms from your terminal
---
 pkgs/by-name/cl/cli-notify/package.nix | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)
 create mode 100644 pkgs/by-name/cl/cli-notify/package.nix

diff --git a/pkgs/by-name/cl/cli-notify/package.nix b/pkgs/by-name/cl/cli-notify/package.nix
new file mode 100644
index 000000000000..e49924d5321b
--- /dev/null
+++ b/pkgs/by-name/cl/cli-notify/package.nix
@@ -0,0 +1,24 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+}:
+buildGoModule {
+  pname = "notify";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "NewDawn0";
+    repo = "notify";
+    rev = "b40a50df9464602b21b25c48a99197af842270f3";
+    hash = "sha256-PnNrb5qd8qJlR3pRkgf3pgG66KqlzBjzXg1LyfKbav4=";
+  };
+  vendorHash = "sha256-pyNBOPzzJ+ZcIlGP0DP+MEbQt52XyqJJ/bo+OsmPwUk=";
+
+  meta = with lib; {
+    description = "Create forms and send notifications from the CLI";
+    homepage = "https://github.com/NewDawn0/notify";
+    maintainers = with maintainers; [NewDawn0];
+    license = licenses.mit;
+  };
+}
