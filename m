From: "jacobi petrucciani" <j@cobi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] httptap: init at 0.0.8
Date: Tue, 04 Feb 2025 15:54:08 +0000
Message-ID: <379366.patch.c035055fd595@nixpkgs.nixlore.dev>
In-Reply-To: <379366@nixpkgs.nixlore.dev>
References: <379366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379366/commits/c035055fd595ec08e6e0f3a5700d8a802f320eda
X-GitHub-Login: jpetrucciani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/httptap/package.nix | 49 +++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/ht/httptap/package.nix

diff --git a/pkgs/by-name/ht/httptap/package.nix b/pkgs/by-name/ht/httptap/package.nix
new file mode 100644
index 000000000000..547ac3ce14d9
--- /dev/null
+++ b/pkgs/by-name/ht/httptap/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  fetchpatch,
+}:
+
+buildGoModule rec {
+  pname = "httptap";
+  version = "0.0.8";
+
+  src = fetchFromGitHub {
+    owner = "monasticacademy";
+    repo = "httptap";
+    tag = "v${version}";
+    hash = "sha256-1BtV5ao5dAKSINdUdJD/wxTMFXXiP8Vy1A7gQfVIsUQ=";
+  };
+
+  patches = [
+    # this patch updates go.mod to include missing dependencies
+    # https://github.com/monasticacademy/httptap/pull/13
+    (fetchpatch {
+      name = "update-go-mod";
+      url = "https://github.com/monasticacademy/httptap/commit/3b520725c784d6435be6a51c58ae847bae729962.patch";
+      hash = "sha256-0dPq0Ldu1m8YZKctFtoUcbQdmx6sqjA8EVhTeMwNWx8=";
+    })
+  ];
+
+  vendorHash = "sha256-+TtHw2KdeNHCgnMnkxJJ9shqsrlbeTzYwbPH0dJmCjM=";
+
+  env.CGO_ENABLED = 0;
+
+  subPackages = [
+    "."
+  ];
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = {
+    description = "View HTTP/HTTPS requests made by any Linux program";
+    homepage = "https://github.com/monasticacademy/httptap";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jpetrucciani ];
+    mainProgram = "httptap";
+  };
+}
