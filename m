From: "Anugrah" <pnanugrah@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] archimede: init at 0.0.2
Date: Mon, 11 Nov 2024 19:47:35 +0000
Message-ID: <355257.patch.aee73ac48858@nixpkgs.nixlore.dev>
In-Reply-To: <355257@nixpkgs.nixlore.dev>
References: <355257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355257/commits/aee73ac48858d0820eedd2b32930de92e18f5410
X-GitHub-Login: anugrahn1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/archimede/package.nix | 30 +++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/ar/archimede/package.nix

diff --git a/pkgs/by-name/ar/archimede/package.nix b/pkgs/by-name/ar/archimede/package.nix
new file mode 100644
index 000000000000..4db745f62caa
--- /dev/null
+++ b/pkgs/by-name/ar/archimede/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+let
+  version = "0.0.2";
+in
+buildGoModule {
+  pname = "archimede";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "gennaro-tedesco";
+    repo = "archimede";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-7P7PtzYlcNYG2+KW9zvcaRlTW+vHw8jeLD2dEQXmrzc=";
+  };
+
+  vendorHash = "sha256-F74TVp6+UdV31YVYYHWtdIzpbbiYM2I8csGobesFN2g=";
+
+  meta = {
+    homepage = "https://github.com/gennaro-tedesco/archimede";
+    description = "Unobtrusive directory information fetcher";
+    license = lib.licenses.asl20;
+    mainProgram = "archimede";
+    maintainers = [ lib.maintainers.anugrahn1 ];
+  };
+}
