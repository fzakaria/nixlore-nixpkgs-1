From: "Anna" <me@annahaig.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] streamlabels: init at 1.0.0
Date: Wed, 25 Jun 2025 10:56:26 +0000
Message-ID: <419840.patch.a6cb518624e4@nixpkgs.nixlore.dev>
In-Reply-To: <419840@nixpkgs.nixlore.dev>
References: <419840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419840/commits/a6cb518624e4d1bfec7de0e3d796d1660554e29b
X-GitHub-Login: teken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/streamlabels/package.nix | 31 ++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/st/streamlabels/package.nix

diff --git a/pkgs/by-name/st/streamlabels/package.nix b/pkgs/by-name/st/streamlabels/package.nix
new file mode 100644
index 000000000000..71b1bbfb191c
--- /dev/null
+++ b/pkgs/by-name/st/streamlabels/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+buildGoModule (finalAttrs: {
+  pname = "streamlabels";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "teken";
+    repo = "streamlabels";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-FAu00SucWHMQbhp9mJYIdPWtbiny09LABYkeZdV10GQ=";
+  };
+
+  vendorHash = "sha256-eZQe8gstzj9BxjuZiXV1UFnuzjICJBFjiTpJNGFiyFI=";
+
+  meta = {
+    description = "A small go app to get basic stream labels for twitch";
+    longDescription = ''
+      A simple Go program to generate text files containing Twitch stream information like newest followers, subscribers, and bits leaderboard.
+      These files can then be used as sources in OBS Studio or other streaming software.
+    '';
+    homepage = "https://github.com/teken/streamlabels";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [
+      teken
+    ];
+  };
+})
