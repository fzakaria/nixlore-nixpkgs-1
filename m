From: "lilly" <li@lly.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nm-file-secret-agent: init at v1.0.0
Date: Fri, 20 Dec 2024 14:35:55 +0000
Message-ID: <366838.patch.d781bfdabf07@nixpkgs.nixlore.dev>
In-Reply-To: <366838@nixpkgs.nixlore.dev>
References: <366838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366838/commits/d781bfdabf07e8fc5d188025bae2a2dfdb96d975
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A small program that can provide secrets based on configured files contents to NetworkManager.
This allows protected values to be stored outside of the profile definitions while still configuring the connection itself declaratively.

For more information and use-case description see https://git.lly.sh/lilly/nm-file-secret-agent

(cherry picked from commit 904ffed79eccc1adb4d6ba3176a7ff08d2d86555)
---
 .../nm/nm-file-secret-agent/package.nix       | 34 +++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/nm/nm-file-secret-agent/package.nix

diff --git a/pkgs/by-name/nm/nm-file-secret-agent/package.nix b/pkgs/by-name/nm/nm-file-secret-agent/package.nix
new file mode 100644
index 000000000000..beef2962e903
--- /dev/null
+++ b/pkgs/by-name/nm/nm-file-secret-agent/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  dbus,
+  networkmanager,
+  pkg-config,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage rec {
+  name = "nm-file-secret-agent";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "lilioid";
+    repo = "nm-file-secret-agent";
+    rev = "v${version}";
+    hash = "sha256-5L4bhf6nsINZD+oINC1f71P2cebPG7bzDYtlsU8UMMk=";
+  };
+  cargoHash = "sha256-SlYz55hc9HEueN7AYVpqadxQjI0hERcdQSJ7rEPnbVE=";
+  buildInputs = [ dbus ];
+  nativeBuildInputs = [ pkg-config ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "NetworkManager secret agent that responds with the content of preconfigured files";
+    mainProgram = "nm-file-secret-agent";
+    homepage = "https://github.com/lilioid/nm-file-secret-agent/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ lilioid ];
+    platforms = lib.lists.intersectLists dbus.meta.platforms networkmanager.meta.platforms;
+  };
+}
