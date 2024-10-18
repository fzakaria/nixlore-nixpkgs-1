From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dnslookup: init at 1.11.1
Date: Fri, 18 Oct 2024 20:48:37 +0000
Message-ID: <349630.patch.5d9990a7fe23@nixpkgs.nixlore.dev>
In-Reply-To: <349630@nixpkgs.nixlore.dev>
References: <349630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349630/commits/5d9990a7fe231ae2fdf04e480ca4b526c1bca4be
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dn/dnslookup/package.nix | 28 +++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/dn/dnslookup/package.nix

diff --git a/pkgs/by-name/dn/dnslookup/package.nix b/pkgs/by-name/dn/dnslookup/package.nix
new file mode 100644
index 000000000000..8491c0597a69
--- /dev/null
+++ b/pkgs/by-name/dn/dnslookup/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "dnslookup";
+  version = "1.11.1";
+
+  src = fetchFromGitHub {
+    owner = "ameshkov";
+    repo = "dnslookup";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-zgEW4ANIlwF0f6YqTQicGhGgLc9RaL7Xy0wg/ICzOK4=";
+  };
+
+  vendorHash = "sha256-pdnKYsXBw/IjakUyQym4thnO3gXgvwNm80Ha8AUVt54=";
+
+  meta = {
+    changelog = "https://github.com/ameshkov/dnslookup/releases/tag/v${version}";
+    description = "Simple command line utility to make DNS lookups to the specified server";
+    homepage = "https://github.com/ameshkov/dnslookup";
+    license = lib.licenses.mit;
+    mainProgram = "dnslookup";
+    maintainers = [ lib.maintainers.philiptaron ];
+  };
+}
