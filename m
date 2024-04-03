From: "imad.nyc" <me@imad.nyc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gembro: init at unstable-2022-01-25
Date: Wed, 03 Apr 2024 17:45:08 +0000
Message-ID: <301308.patch.4dbea6faaa24@nixpkgs.nixlore.dev>
In-Reply-To: <301308@nixpkgs.nixlore.dev>
References: <301308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301308/commits/4dbea6faaa2481ad79fb30a4dd166191e92d19c6
X-GitHub-Login: imadnyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gembro/package.nix | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/by-name/ge/gembro/package.nix

diff --git a/pkgs/by-name/ge/gembro/package.nix b/pkgs/by-name/ge/gembro/package.nix
new file mode 100644
index 000000000000..c6b6ac0c7f8a
--- /dev/null
+++ b/pkgs/by-name/ge/gembro/package.nix
@@ -0,0 +1,25 @@
+{lib, fetchFromSourcehut, buildGoModule}:
+
+buildGoModule rec {
+  pname = "gembro";
+  version = "unstable-2022-01-25";
+
+  src = fetchFromSourcehut {
+    owner = "~rafael";
+    repo = pname;
+    rev = "af806922084db15a040dc59a8f3666e60ac4b1f0";
+    hash = "sha256-7uimpoNJjk3htMHmCPRVpy11mu2wjQk4DVSTzRQ2h5o=";
+  };
+
+  vendorHash = "sha256-EiDG2iWtkMTokQBsmd2vfUSHz6Jf98V2Yj3nU76sKPc=";
+
+  meta = with lib; {
+    description = "A mouse-driven CLI Gemini client with Gopher support";
+    mainProgram = "gembro";
+    homepage = "https://git.sr.ht/~rafael/gembro";
+    license = licenses.gpl3;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ imadnyc ];
+  };
+}
+
