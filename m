From: "faust403" <vl.averkov@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] add neutrond to nixpkgs
Date: Fri, 05 Jan 2024 19:09:14 +0000
Message-ID: <278988.patch.2a8a625cecba@nixpkgs.nixlore.dev>
In-Reply-To: <278988@nixpkgs.nixlore.dev>
References: <278988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278988/commits/2a8a625cecba246497b305f5a98208a7bd0409f4
X-GitHub-Login: faust403
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../blockchains/neutron/default.nix           | 50 +++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/applications/blockchains/neutron/default.nix

diff --git a/pkgs/applications/blockchains/neutron/default.nix b/pkgs/applications/blockchains/neutron/default.nix
new file mode 100644
index 000000000000..d3219e1e8799
--- /dev/null
+++ b/pkgs/applications/blockchains/neutron/default.nix
@@ -0,0 +1,50 @@
+{ buildGoModule
+, fetchFromGitHub
+, lib
+}: buildGoModule rec {
+  pname = "neutrond";
+  version = "2.0.0";
+  commit = "e605ed3db4381994ee8185ba4a0ff0877d34e67f";
+
+  src = (fetchFromGitHub {
+    owner = "neutron-org";
+    repo = "neutron";
+    rev = "v${version}";
+    sha256 = "sha256-NuoOlrciBeL2f/A7wlQBqYlYJhSYucXRhLgxdasfyhI=";
+  });
+
+  vendorHash = "sha256-uLInKbuL886cfXCyQvIDZJHUC8AK9fR39yNBHDO+Qzc=";
+
+  GOFLAGS = "-trimpath";
+  CGO_ENABLED = 0;
+
+  ldflags = [
+    "-w -s"
+    "-X github.com/cosmos/cosmos-sdk/version.Name=neutron"
+    "-X github.com/cosmos/cosmos-sdk/version.AppName=neutrond"
+    "-X github.com/cosmos/cosmos-sdk/version.Version=${version}"
+    "-X github.com/cosmos/cosmos-sdk/version.Commit=${commit}"
+    "-X github.com/cosmos/cosmos-sdk/version.BuildTags=gcc,netgo"
+  ];
+
+  subPackages = [
+    "cmd/neutrond"
+  ];
+
+  meta = with lib; {
+    description = "Neutron node";
+
+    longDescription = ''
+      Neutron node to interact with neutron blockchain
+    '';
+
+    homepage = "https://github.com/neutron-org/neutron";
+
+    license = licenses.asl20; # Apache license
+
+    maintainers = with maintainers; [
+      pr0n00gler
+      foxpy
+    ];
+  };
+}
