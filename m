From: "Darwin" <accfordarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] added package "reachable"
Date: Tue, 24 Dec 2024 18:47:56 +0000
Message-ID: <367982.patch.1353e19b1534@nixpkgs.nixlore.dev>
In-Reply-To: <367982@nixpkgs.nixlore.dev>
References: <367982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367982/commits/1353e19b1534d436798610eac7f58c90e4b38a5f
X-GitHub-Login: darwincereska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reachable/package.nix | 29 +++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/re/reachable/package.nix

diff --git a/pkgs/by-name/re/reachable/package.nix b/pkgs/by-name/re/reachable/package.nix
new file mode 100644
index 000000000000..8a165556a9cc
--- /dev/null
+++ b/pkgs/by-name/re/reachable/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+}:
+buildGoModule rec {
+  pname = "reachable";
+  version = "0.1.0";
+  src = fetchFromGitHub {
+    owner = "italolelis";
+    repo = "reachable";
+    rev = version;
+    hash = "sha256-pEwqJidB+mRnic92K+y21h/ETuocTzlZNVVwCnmFeaA=";
+  };
+  vendorHash = "sha256-Imu8OWpywSszAmUD4FhR7lw2/zsgGl2QV8Edzob7RTA=";
+
+  ldflags = [
+    "-X cmd.version=${version}"
+  ];
+
+  meta = {
+    description = "Reachable is a CLI tool to check if a domain is up ";
+    homepage = "https://github.com/italolelis/reachable";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ darwincereska ];
+    mainProgram = "reachable";
+  };
+
+}
\ No newline at end of file
