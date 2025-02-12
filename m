From: "Artem Klevtsov" <a.a.klevtsov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] redpanda-connect: init at 4.47.1
Date: Wed, 12 Feb 2025 13:59:18 +0000
Message-ID: <381463.patch.031eb222b643@nixpkgs.nixlore.dev>
In-Reply-To: <381463@nixpkgs.nixlore.dev>
References: <381463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381463/commits/031eb222b643cd30bab0ebd06184bf006c6438c9
X-GitHub-Login: artemklevtsov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/redpanda-connect/package.nix | 45 ++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/re/redpanda-connect/package.nix

diff --git a/pkgs/by-name/re/redpanda-connect/package.nix b/pkgs/by-name/re/redpanda-connect/package.nix
new file mode 100644
index 000000000000..3ff3410d9c7d
--- /dev/null
+++ b/pkgs/by-name/re/redpanda-connect/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule rec {
+  pname = "redpanda-connect";
+  version = "4.47.1";
+
+  src = fetchFromGitHub {
+    owner = "redpanda-data";
+    repo = "connect";
+    tag = "v${version}";
+    hash = "sha256-hyOJf3b6tGB/Wycc7pE70o3pmr+V9hBA+JbDTu+bXws=";
+  };
+
+  proxyVendor = true;
+
+  subPackages = [
+    "cmd/redpanda-connect"
+  ];
+
+  vendorHash = "sha256-blBwp4XEuah+rCj0EuOyK4r/DXd5Hv5A7/Z2W5wPZdE=";
+
+#  doCheck = false;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.Version=${version}"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Fancy stream processing made operationally mundane";
+    mainProgram = "redpanda-connect";
+    homepage = "https://www.redpanda.com/connect";
+    changelog = "https://github.com/redpanda-data/connect/blob/v${version}/CHANGELOG.md";
+    license = lib.licenses.bsl11;
+    maintainers = with lib.maintainers; [ sagikazarmark ];
+  };
+}
