From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] carl: init at 0.3.1
Date: Wed, 25 Dec 2024 13:04:13 +0000
Message-ID: <368115.patch.6fd8542b7662@nixpkgs.nixlore.dev>
In-Reply-To: <368115@nixpkgs.nixlore.dev>
References: <368115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368115/commits/6fd8542b7662a6ee60d31219969bae8700b64a95
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/carl/package.nix | 35 ++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/ca/carl/package.nix

diff --git a/pkgs/by-name/ca/carl/package.nix b/pkgs/by-name/ca/carl/package.nix
new file mode 100644
index 000000000000..2edda72c7951
--- /dev/null
+++ b/pkgs/by-name/ca/carl/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "carl";
+  version = "0.3.1";
+
+  src = fetchFromGitHub {
+    owner = "b1rger";
+    repo = "carl";
+    rev = "v${version}";
+    hash = "sha256-+l11eP+1qKrWbZhyUJgQ8FgQ+2rncx778F5RPzCfvV4=";
+  };
+
+  doCheck = false;
+
+  cargoHash = "sha256-nBl34szwEQX26MibfT10E55czYXN3/9W3y2z936KqTc=";
+
+  meta = {
+    description = "cal(1) with more features and written in rust";
+    longDescription = ''
+      Carl is a calendar for the commandline. It tries to mimic the various cal(1)
+      implementations out there, but also adds enhanced features like colors and ical
+      support
+    '';
+    homepage = "https://github.com/b1rger/carl";
+    changelog = "https://github.com/b1rger/carl/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ matthewcroughan ];
+    mainProgram = "carl";
+  };
+}
