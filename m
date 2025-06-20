From: "Dustin Frisch" <fooker@lab.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netns-proxy: init at 0.2.1
Date: Fri, 20 Jun 2025 11:12:34 +0000
Message-ID: <418402.patch.a1bf410187c6@nixpkgs.nixlore.dev>
In-Reply-To: <418402@nixpkgs.nixlore.dev>
References: <418402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418402/commits/a1bf410187c62cbf70fbb0ebded9d3f6400cdb54
X-GitHub-Login: fooker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netns-proxy/package.nix | 32 +++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/ne/netns-proxy/package.nix

diff --git a/pkgs/by-name/ne/netns-proxy/package.nix b/pkgs/by-name/ne/netns-proxy/package.nix
new file mode 100644
index 000000000000..dd80465f5edf
--- /dev/null
+++ b/pkgs/by-name/ne/netns-proxy/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "netns-proxy";
+  version = "0.2.1";
+
+  src = fetchFromGitHub {
+    owner = "fooker";
+    repo = "netns-proxy";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-sTOhoiBCKognc5SIj9SVfhyjnuatHbIRNtQ73SxWX+Q=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-rf4cazRrHxHdT4U58sJtAHU2pfZ5+oAerSVdEt9/bGA=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Simple and slim proxy to forward ports from and into linux network namespaces";
+    homepage = "https://github.com/fooker/netns-proxy";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    mainProgram = "netns-proxy";
+    maintainers = with lib.maintainers; [ fooker ];
+  };
+})
