From: "The Galaxy" <galaxy@dmc.chat>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] massdns: init at 1.0.0
Date: Mon, 30 Oct 2023 09:04:58 +0000
Message-ID: <264318.patch.c162e9aa73b8@nixpkgs.nixlore.dev>
In-Reply-To: <264318@nixpkgs.nixlore.dev>
References: <264318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264318/commits/c162e9aa73b85a3d6abc3db4e12519caa2be8208
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/massdns/package.nix | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/ma/massdns/package.nix

diff --git a/pkgs/by-name/ma/massdns/package.nix b/pkgs/by-name/ma/massdns/package.nix
new file mode 100644
index 000000000000..9ec8472911a0
--- /dev/null
+++ b/pkgs/by-name/ma/massdns/package.nix
@@ -0,0 +1,26 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "massdns";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "blechschmidt";
+    repo = "massdns";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-wauwb1+/8rLK5OpgUcRSwI/xUymAIo1Amf2FvEBgXfE=";
+  };
+
+  makeFlags = [ "PREFIX=$(out)" ];
+
+  meta = with lib; {
+    description = "High-performance DNS stub resolver for bulk lookups and reconnaissance";
+    homepage = "https://github.com/blechschmidt/massdns";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ galaxy ];
+    platforms = platforms.linux;
+  };
+})
