From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cook-framework: init at 2.2.1
Date: Sun, 08 Sep 2024 21:51:03 +0000
Message-ID: <340605.patch.4a208d7c65ea@nixpkgs.nixlore.dev>
In-Reply-To: <340605@nixpkgs.nixlore.dev>
References: <340605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340605/commits/4a208d7c65eac5e807b2b8b238d9001ee2ffdac6
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cook-framework/package.nix | 32 ++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/co/cook-framework/package.nix

diff --git a/pkgs/by-name/co/cook-framework/package.nix b/pkgs/by-name/co/cook-framework/package.nix
new file mode 100644
index 000000000000..8d8591750945
--- /dev/null
+++ b/pkgs/by-name/co/cook-framework/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "cook-framework";
+  version = "2.2.1";
+
+  src = fetchFromGitHub {
+    owner = "glitchedgitz";
+    repo = "cook";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-DK0kbvM11t64nGkrzThZgSruHTCHAPP374YPWmoM50g=";
+  };
+
+  sourceRoot = "${src.name}/v2";
+
+  vendorHash = "sha256-VpNr06IiVKpMsJXzcKCuNfJ+T+zeA9dMBMp6jeCRgn8=";
+
+  doCheck = false; # uses network to fetch data sources
+
+  meta = {
+    description = "Wordlist generator, splitter, merger, finder, saver for security researchers, bug bounty and hackers";
+    homepage = "https://github.com/glitchedgitz/cook";
+    changelog = "https://github.com/glitchedgitz/cook/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    mainProgram = "cook";
+    maintainers = with lib.maintainers; [ tomasajt ];
+  };
+}
