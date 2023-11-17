From: "IogaMaster" <iogamastercode@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] compfy: init at 1.7.0
Date: Fri, 17 Nov 2023 03:50:14 +0000
Message-ID: <268014.patch.058abd788c9f@nixpkgs.nixlore.dev>
In-Reply-To: <268014@nixpkgs.nixlore.dev>
References: <268014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268014/commits/058abd788c9f445c96105bb8a3b27043725af9f7
X-GitHub-Login: IogaMaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/allusive-dev/compfy
---
 pkgs/by-name/co/compfy/package.nix | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/co/compfy/package.nix

diff --git a/pkgs/by-name/co/compfy/package.nix b/pkgs/by-name/co/compfy/package.nix
new file mode 100644
index 000000000000..af7eeccb4e7c
--- /dev/null
+++ b/pkgs/by-name/co/compfy/package.nix
@@ -0,0 +1,30 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, picom
+, pcre2
+}:
+
+picom.overrideAttrs (oldAttrs: rec {
+  pname = "compfy";
+  version = "1.7.0";
+
+  src = fetchFromGitHub {
+    owner = "allusive-dev";
+    repo = "compfy";
+    rev = version;
+    hash = "sha256-tuM+nT2dp3L5QIMZcO/W6tmDLSDt1IQposzrS5NzYpw=";
+  };
+
+  buildInputs = [ pcre2 ] ++ oldAttrs.buildInputs;
+  postInstall = ''''; # This is to blank out the post install
+
+  meta = with lib; {
+    description = "A compositor for X11, based on Picom";
+    homepage = "https://github.com/allusive-dev/compfy";
+    license = with lib.licenses; [ mit mpl20 ];
+    maintainers = with maintainers; [ allusive iogamaster ];
+    mainProgram = "compfy";
+    platforms = platforms.all;
+  };
+})
