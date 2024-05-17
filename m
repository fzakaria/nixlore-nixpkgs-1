From: "YvesStraten" <yves.straten@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] picom-pijulius: init at e7b1488
Date: Fri, 17 May 2024 02:32:54 +0000
Message-ID: <312335.patch.c73a2d2055a2@nixpkgs.nixlore.dev>
In-Reply-To: <312335@nixpkgs.nixlore.dev>
References: <312335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312335/commits/c73a2d2055a26b89aeb0c8ba61cff4aa6bca93fc
X-GitHub-Login: YvesStraten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/picom-pijulius/package.nix | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)
 create mode 100644 pkgs/by-name/pi/picom-pijulius/package.nix

diff --git a/pkgs/by-name/pi/picom-pijulius/package.nix b/pkgs/by-name/pi/picom-pijulius/package.nix
new file mode 100644
index 000000000000..df08d7d23f5a
--- /dev/null
+++ b/pkgs/by-name/pi/picom-pijulius/package.nix
@@ -0,0 +1,22 @@
+{ picom, lib, fetchFromGitHub }:
+picom.overrideAttrs (oldAttrs: rec {
+  pname = "picom-pijulius";
+  version = "e7b1488";
+
+  src = fetchFromGitHub {
+    owner = "pijulius";
+    repo = "picom";
+    rev = "${version}";
+    sha256 = "1xi7bk8yicdvpn17cjws9q4xff8dcgl664i6pkdyhfwwg3j6j1b1";
+    fetchSubmodules = true;
+  };
+
+  meta = with lib; {
+    description = "Pijuliu's picom fork";
+    homepage = "https://github.com/pijulius/picom";
+    license = licenses.mpl20;
+    mainProgram = "picom";
+    maintainers = with maintainers; oldAttrs.meta.maintainers ++ [ YvesStraten ];
+    platforms = platforms.linux;
+  };
+})
