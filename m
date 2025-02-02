From: "Dustin Frisch" <fooker@lab.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] netobserv-ebpf-agent: Init at 1.7.0-community
Date: Sun, 02 Feb 2025 12:57:51 +0000
Message-ID: <378807.patch.5ba0d942f977@nixpkgs.nixlore.dev>
In-Reply-To: <378807@nixpkgs.nixlore.dev>
References: <378807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378807/commits/5ba0d942f977cf2a24ac8e8be4702e412b2759fa
X-GitHub-Login: fooker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ne/netobserv-ebpf-agent/package.nix       | 35 +++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/ne/netobserv-ebpf-agent/package.nix

diff --git a/pkgs/by-name/ne/netobserv-ebpf-agent/package.nix b/pkgs/by-name/ne/netobserv-ebpf-agent/package.nix
new file mode 100644
index 000000000000..6973e777e1f1
--- /dev/null
+++ b/pkgs/by-name/ne/netobserv-ebpf-agent/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  ...
+}:
+
+buildGoModule rec {
+  name = "netobserv-ebpf-agent";
+
+  src = fetchFromGitHub {
+    owner = "netobserv";
+    repo = name;
+    tag = "v1.7.0-community";
+    hash = "sha256-6FErDakmEXHgIiGvZTOi2Mv2MTagD4ZNTUr2GvVrNPc=";
+  };
+
+  vendorHash = null;
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  postInstall = ''
+    mv $out/bin/cmd $out/bin/${name}
+  '';
+
+  meta = {
+    description = "Network Observability eBPF Agent";
+    homepage = "https://github.com/netobserv/netobserv-ebpf-agent";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fooker ];
+  };
+}
