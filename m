From: "Carlos Alexandro Becker" <caarlos0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sequin: init at 0.2.0
Date: Fri, 22 Nov 2024 01:26:35 +0000
Message-ID: <358034.patch.cac396db249b@nixpkgs.nixlore.dev>
In-Reply-To: <358034@nixpkgs.nixlore.dev>
References: <358034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358034/commits/cac396db249b4e71efcfc2052a06c13f85152650
X-GitHub-Login: caarlos0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Carlos Alexandro Becker <caarlos0@users.noreply.github.com>

Co-authored-by: Donovan Glover <donovan@dglover.co>
---
 pkgs/by-name/se/sequin/package.nix | 32 ++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/se/sequin/package.nix

diff --git a/pkgs/by-name/se/sequin/package.nix b/pkgs/by-name/se/sequin/package.nix
new file mode 100644
index 000000000000..aa549c87b63b
--- /dev/null
+++ b/pkgs/by-name/se/sequin/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "sequin";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "charmbracelet";
+    repo = "sequin";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-uXfpsrjkJ/qdzoaJXY4vJJPEgcnH7wwFvfHskmEK5VA=";
+  };
+
+  vendorHash = "sha256-gdFmvLnf5xW7MKOlRueeoLDTCs7LgMtKiVHS0PAwomc=";
+
+  ldflags = [
+    "-X main.Version=${version}"
+  ];
+
+  meta = {
+    description = "Human-readable ANSI sequences";
+    homepage = "https://github.com/charmbracelet/sequin";
+    changelog = "https://github.com/charmbracelet/sequin/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ caarlos0 ];
+    mainProgram = "sequin";
+  };
+}
