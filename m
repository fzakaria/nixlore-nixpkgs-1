From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maildir-rank-addr: init at 1.4.1
Date: Fri, 13 Dec 2024 12:20:01 +0000
Message-ID: <364888.patch.a88eedeec72e@nixpkgs.nixlore.dev>
In-Reply-To: <364888@nixpkgs.nixlore.dev>
References: <364888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364888/commits/a88eedeec72e99093232dc5491d20725d8da55bf
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/maildir-rank-addr/package.nix | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/ma/maildir-rank-addr/package.nix

diff --git a/pkgs/by-name/ma/maildir-rank-addr/package.nix b/pkgs/by-name/ma/maildir-rank-addr/package.nix
new file mode 100644
index 000000000000..4d3fd086e1e6
--- /dev/null
+++ b/pkgs/by-name/ma/maildir-rank-addr/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+  ...
+}:
+buildGoModule rec {
+  pname = "maildir-rank-addr";
+  version = "1.4.1";
+
+  src = fetchFromGitHub {
+    owner = "ferdinandyb";
+    repo = "maildir-rank-addr";
+    tag = "v${version}";
+    hash = "sha256-3iDvVeiQjyck4+/IvxOe6w2ebR7yju2dV1ijVpajsKU=";
+  };
+
+  vendorHash = "sha256-Wl7KfvNYtvSUiYS1LpN027SrU+K3Uq0UQHv7slC2Xwc=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Generate a ranked addressbook from a maildir folder";
+    homepage = "https://github.com/ferdinandyb/maildir-rank-addr";
+    changelog = "https://github.com/ferdinandyb/maildir-rank-addr/blob/v${version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    mainProgram = "maildir-rank-addr";
+    maintainers = with lib.maintainers; [ antonmosich ];
+  };
+}
