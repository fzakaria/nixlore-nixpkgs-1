From: "mjarosie" <mjarosie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] openfga: init at 1.5.0
Date: Fri, 08 Mar 2024 22:40:49 +0000
Message-ID: <294367.patch.e44c8bc7e9f5@nixpkgs.nixlore.dev>
In-Reply-To: <294367@nixpkgs.nixlore.dev>
References: <294367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294367/commits/e44c8bc7e9f567d7dd1f8f86a69e582b6dc6974e
X-GitHub-Login: mjarosie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openfga/package.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/op/openfga/package.nix

diff --git a/pkgs/by-name/op/openfga/package.nix b/pkgs/by-name/op/openfga/package.nix
new file mode 100644
index 000000000000..5fcccee71599
--- /dev/null
+++ b/pkgs/by-name/op/openfga/package.nix
@@ -0,0 +1,27 @@
+{ lib, buildGoModule, fetchFromGitHub, go }:
+
+buildGoModule rec {
+  pname = "openfga";
+  version = "1.5.0";
+
+  src = fetchFromGitHub {
+    owner = "openfga";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-lqAoIOnizfvZm/NjGeinXzoci+ykmzdFtLDGeNoi97c=";
+  };
+
+  vendorHash = "sha256-vUfyo7/mapAzNs6RV+GVj5gOPEpMypNNIkoUgnBYTjA=";
+
+  meta = with lib; {
+    description = "A high performance and flexible authorization/permission engine built for developers and inspired by Google Zanzibar";
+    homepage = "https://openfga.dev/";
+    license = licenses.asl20;
+    mainProgram = "openfga";
+    maintainers = with maintainers; [ mjarosie ];
+  };
+
+  buildPhase = ''
+    go build -o $out/openfga ./cmd/openfga
+  '';
+}
