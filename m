From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blivet-gui: patch hardcoded binary paths
Date: Wed, 18 Jun 2025 22:34:05 +0000
Message-ID: <417981.patch.0ba99e943ef6@nixpkgs.nixlore.dev>
In-Reply-To: <417981@nixpkgs.nixlore.dev>
References: <417981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417981/commits/0ba99e943ef6e532f59b9fd9379d5789bf204a5e
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blivet-gui/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/bl/blivet-gui/package.nix b/pkgs/by-name/bl/blivet-gui/package.nix
index 69b5c03a9521..fca867456073 100644
--- a/pkgs/by-name/bl/blivet-gui/package.nix
+++ b/pkgs/by-name/bl/blivet-gui/package.nix
@@ -35,6 +35,8 @@ python3.pkgs.buildPythonApplication rec {
     substituteInPlace blivetgui/gui_utils.py --replace-fail /usr/share $out/share
     substituteInPlace blivet-gui --replace-fail "pkexec blivet-gui-daemon" "pkexec $out/bin/blivet-gui-daemon"
     substituteInPlace blivet-gui --replace-fail "pkexec" "${pkexecPath}"
+    substituteInPlace blivet-gui.desktop --replace-fail /usr/bin/blivet-gui $out/bin/blivet-gui
+    substituteInPlace org.fedoraproject.pkexec.blivet-gui.policy --replace-fail /usr/bin/blivet-gui-daemon $out/bin/blivet-gui-daemon
   '';
 
   nativeBuildInputs = [
