From: "chn" <chn@chn.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] git-lfs-transfer: init at unstable-2024-10-07
Date: Mon, 21 Oct 2024 03:57:12 +0000
Message-ID: <350130.patch.539e4e2733a8@nixpkgs.nixlore.dev>
In-Reply-To: <350130@nixpkgs.nixlore.dev>
References: <350130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350130/commits/539e4e2733a8dcf43fb7c38eded1f79800dd9fce
X-GitHub-Login: CHN-beta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Loïc Reynier <88983487+loicreynier@users.noreply.github.com>
Co-authored-by: Arne Keller <2012gdwu+github@posteo.de>
Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
---
 pkgs/by-name/gi/git-lfs-transfer/package.nix | 26 ++++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/gi/git-lfs-transfer/package.nix

diff --git a/pkgs/by-name/gi/git-lfs-transfer/package.nix b/pkgs/by-name/gi/git-lfs-transfer/package.nix
new file mode 100644
index 000000000000..576a2b81f459
--- /dev/null
+++ b/pkgs/by-name/gi/git-lfs-transfer/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+buildGoModule {
+  pname = "git-lfs-transfer";
+  version = "0.1.0-unstable-2024-10-07";
+
+  src = fetchFromGitHub {
+    owner = "charmbracelet";
+    repo = "git-lfs-transfer";
+    rev = "422d24414fe4b803849b3f6fe7c4d8ab1b40803b";
+    hash = "sha256-YsplPW3i4W1RfkWQI1eGXFXb3JofQwKe+9LbjxeL1cM=";
+  };
+
+  vendorHash = "sha256-1cGlhLdnU6yTqzcB3J1cq3gawncbtdgkb3LFh2ZmXbM=";
+
+  meta = {
+    description = "Server-side implementation of the Git LFS pure-SSH protocol";
+    mainProgram = "git-lfs-transfer";
+    homepage = "https://github.com/charmbracelet/git-lfs-transfer";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ chn ];
+  };
+}
