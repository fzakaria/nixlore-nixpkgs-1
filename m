From: "Marcelo Giles" <marcelogiles@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cloudquery: init at 6.11.2
Date: Thu, 21 Nov 2024 00:05:46 +0000
Message-ID: <357718.patch.414b506d2a31@nixpkgs.nixlore.dev>
In-Reply-To: <357718@nixpkgs.nixlore.dev>
References: <357718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357718/commits/414b506d2a31530129500dd2061157dcd266391b
X-GitHub-Login: mrgiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

remove with lib

remove gen binary
---
 pkgs/by-name/cl/cloudquery/package.nix | 52 ++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/cl/cloudquery/package.nix

diff --git a/pkgs/by-name/cl/cloudquery/package.nix b/pkgs/by-name/cl/cloudquery/package.nix
new file mode 100644
index 000000000000..3b245cf82414
--- /dev/null
+++ b/pkgs/by-name/cl/cloudquery/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "cloudquery";
+  version = "6.11.2";
+
+  src = fetchFromGitHub {
+    owner = "cloudquery";
+    repo = "cloudquery";
+    rev = "refs/tags/cli-v${version}";
+    hash = "sha256-zVzHPAN/UAVQF56qcoIFOqtX/Aek3+1lO2O965UYxPM=";
+  };
+
+  vendorHash = "sha256-9YvsVflHr4QSVCYCcWg1Okmncc1sNteMJEAdz92BIgI=";
+
+  CGO_ENABLED = 0;
+
+  modRoot = "cli";
+
+  # Some checks fail to download deps
+  doCheck = false;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/cloudquery/cloudquery/cli/cmd.Version=${version}"
+  ];
+
+  postInstall = ''
+    mv $out/bin/cli $out/bin/cloudquery
+    rm $out/bin/gen
+  '';
+
+  meta = {
+    description = "Data movement tool to sync data from any source to any destination";
+    mainProgram = "cloudquery";
+    longDescription = ''
+      CloudQuery is a versatile open-source data movement tool built for developers
+      that allows you to sync data from any source to any destination.
+    '';
+    homepage = "https://www.cloudquery.io";
+    changelog = "https://github.com/cloudquery/cloudquery/releases/tag/v${version}";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [
+      mrgiles
+    ];
+  };
+}
