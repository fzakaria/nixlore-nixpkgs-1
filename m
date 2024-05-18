From: "Cameron Dart" <8763518+SkamDart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] firefox-sync-client: init at 1.7.0
Date: Sat, 18 May 2024 04:15:25 +0000
Message-ID: <312588.patch.34235a8659a9@nixpkgs.nixlore.dev>
In-Reply-To: <312588@nixpkgs.nixlore.dev>
References: <312588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312588/commits/34235a8659a96c66fff2780bc757e7d6b3530880
X-GitHub-Login: SkamDart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fi/firefox-sync-client/package.nix        | 29 +++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/fi/firefox-sync-client/package.nix

diff --git a/pkgs/by-name/fi/firefox-sync-client/package.nix b/pkgs/by-name/fi/firefox-sync-client/package.nix
new file mode 100644
index 000000000000..2ae92760aaf4
--- /dev/null
+++ b/pkgs/by-name/fi/firefox-sync-client/package.nix
@@ -0,0 +1,29 @@
+{ buildGoModule
+, fetchFromGitHub
+, lib
+, nix-update-script
+}:
+
+buildGoModule rec {
+  pname = "firefox-sync-client";
+  version = "1.7.0";
+
+  src = fetchFromGitHub {
+    owner = "Mikescher";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-3r1pKLOO+q8+6mn8un6u8OM49p7DlOhFu9Fe/qqwsXw=";
+  };
+
+  vendorHash = "sha256-MYetPdnnvIBzrYrA+eM9z1P3+P5FumYKH+brvvlwkm4=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    description = "Commandline-utility to list/view/edit/delete entries in a firefox-sync account.";
+    homepage = "https://github.com/Mikescher/firefox-sync-client";
+    license = licenses.asl20;
+    maintainers = [ maintainers.skamdart ];
+    mainProgram = "ffsclient";
+  };
+}
