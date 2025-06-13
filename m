From: "phucleeuwu" <125681538+phucleeuwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/37] yaziPlugins.yatline-githead: init at 0-unstable-2025-05-31
Date: Fri, 13 Jun 2025 07:10:13 +0000
Message-ID: <416358.patch.6c2b3c965449@nixpkgs.nixlore.dev>
In-Reply-To: <416358@nixpkgs.nixlore.dev>
References: <416358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416358/commits/6c2b3c96544977c9af7b56e8481309734e13a4a7
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 48fcb86b58ef40ab21a640fda2422e46b3fb0efb)
Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 .../yazi/plugins/yatline-githead/default.nix  | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100644 pkgs/by-name/ya/yazi/plugins/yatline-githead/default.nix

diff --git a/pkgs/by-name/ya/yazi/plugins/yatline-githead/default.nix b/pkgs/by-name/ya/yazi/plugins/yatline-githead/default.nix
new file mode 100644
index 000000000000..fbd722c2732e
--- /dev/null
+++ b/pkgs/by-name/ya/yazi/plugins/yatline-githead/default.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkYaziPlugin,
+}:
+mkYaziPlugin {
+  pname = "yatline-githead.yazi";
+  version = "0-unstable-2025-05-31";
+
+  src = fetchFromGitHub {
+    owner = "imsi32";
+    repo = "yatline-githead.yazi";
+    rev = "f8f969e84c39ad4215334ea5012183a2a5a6160b";
+    hash = "sha256-Cs8zSYtUfdCmKwIkJwQGyQNeSOmmpPvObCMnGm+32zg=";
+  };
+
+  meta = {
+    description = "githead.yazi with yatline.yazi support";
+    homepage = "https://github.com/imsi32/yatline-githead.yazi";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ khaneliman ];
+  };
+}
