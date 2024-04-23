From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mdns: init at 1.4.3
Date: Tue, 23 Apr 2024 16:28:05 +0000
Message-ID: <306321.patch.11c244ced9c3@nixpkgs.nixlore.dev>
In-Reply-To: <306321@nixpkgs.nixlore.dev>
References: <306321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306321/commits/11c244ced9c3c91d722966f829ab1bd9992b64a1
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdns/package.nix | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/md/mdns/package.nix

diff --git a/pkgs/by-name/md/mdns/package.nix b/pkgs/by-name/md/mdns/package.nix
new file mode 100644
index 000000000000..245b5a234c3e
--- /dev/null
+++ b/pkgs/by-name/md/mdns/package.nix
@@ -0,0 +1,30 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+}:
+
+stdenv.mkDerivation rec {
+  pname = "mdns";
+  version = "1.4.3";
+
+  src = fetchFromGitHub {
+    owner = "mjansson";
+    repo = "mdns";
+    rev = version;
+    hash = "sha256-2uv+Ibnbl6hsdjFqPhcHXbv+nIEIT4+tgtwGndpZCqo=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  meta = with lib; {
+    description = "Public domain mDNS/DNS-SD library in C";
+    homepage = "https://github.com/mjansson/mdns";
+    changelog = "https://github.com/mjansson/mdns/blob/${src.rev}/CHANGELOG";
+    license = licenses.unlicense;
+    maintainers = with maintainers; [ hexa ];
+    platforms = platforms.all;
+  };
+}
