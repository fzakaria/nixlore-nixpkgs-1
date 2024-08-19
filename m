From: "Andrey Donets" <donets.andre@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opera-proxy: init at 1.4.2
Date: Mon, 19 Aug 2024 13:48:40 +0000
Message-ID: <335819.patch.4e6da5fd35a5@nixpkgs.nixlore.dev>
In-Reply-To: <335819@nixpkgs.nixlore.dev>
References: <335819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335819/commits/4e6da5fd35a5e63dccab372c44335f35a8dd78c6
X-GitHub-Login: Ligthiago
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opera-proxy/package.nix | 32 +++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/op/opera-proxy/package.nix

diff --git a/pkgs/by-name/op/opera-proxy/package.nix b/pkgs/by-name/op/opera-proxy/package.nix
new file mode 100644
index 000000000000..4026f12ca9ac
--- /dev/null
+++ b/pkgs/by-name/op/opera-proxy/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "opera-proxy";
+  version = "1.4.2";
+
+  src = fetchFromGitHub {
+    owner = "Snawoot";
+    repo = "opera-proxy";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-vQlf5wDmREhASZ0wn9LmJkHH9De86gRoyxQ3uvZ+Huo=";
+  };
+
+  vendorHash = "sha256-b2rhXChEpMkC9L+12K1NmbAOoSLJH95t8p0mI22zHxw=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = {
+    description = "Standalone client for proxies of Opera VPN";
+    homepage = "https://github.com/Snawoot/opera-proxy";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ Ligthiago ];
+    mainProgram = "opera-proxy";
+  };
+}
