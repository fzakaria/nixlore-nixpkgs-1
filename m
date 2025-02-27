From: "Albert Ilagan" <me@albertilagan.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] heimdall-proxy: init at 0.15.5
Date: Thu, 27 Feb 2025 08:16:10 +0000
Message-ID: <385501.patch.15f0e5abde7b@nixpkgs.nixlore.dev>
In-Reply-To: <385501@nixpkgs.nixlore.dev>
References: <385501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385501/commits/15f0e5abde7b9a73f3ed243185ab6c1a0b552980
X-GitHub-Login: albertilagan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/heimdall-proxy/package.nix | 42 ++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/he/heimdall-proxy/package.nix

diff --git a/pkgs/by-name/he/heimdall-proxy/package.nix b/pkgs/by-name/he/heimdall-proxy/package.nix
new file mode 100644
index 000000000000..e2dccadcdf88
--- /dev/null
+++ b/pkgs/by-name/he/heimdall-proxy/package.nix
@@ -0,0 +1,42 @@
+{
+  fetchFromGitHub,
+  buildGoModule,
+  lib,
+}:
+let
+  version = "0.15.5";
+in
+buildGoModule {
+  inherit version;
+
+  pname = "heimdall-proxy";
+  src = fetchFromGitHub {
+    owner = "dadrus";
+    repo = "heimdall";
+    tag = "v${version}";
+    hash = "sha256-tVWdxhdHr8HvestvGbyfstSagzwIB35Uub+9X64tTAA=";
+  };
+
+  vendorHash = "sha256-DkqM/zkatYskXQl+MOWJX3PkZGHCqyXZ0v/EEJUS3cA=";
+
+  tags = [ "sqlite" ];
+
+  subPackages = [ "." ];
+
+  env.CGO_ENABLED = 0;
+
+  # Pass versioning information via ldflags
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/dadrus/heimdall/version.Version=${version}"
+  ];
+
+  meta = {
+    description = "A cloud native Identity Aware Proxy and Access Control Decision service";
+    homepage = "https://dadrus.github.io/heimdall";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ albertilagan ];
+    mainProgram = "heimdall-proxy";
+  };
+}
