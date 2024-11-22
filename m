From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] scx.cscheds: split into multiple outputs
Date: Fri, 22 Nov 2024 14:31:32 +0000
Message-ID: <358154.patch.b51fd13e16f2@nixpkgs.nixlore.dev>
In-Reply-To: <358154@nixpkgs.nixlore.dev>
References: <358154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358154/commits/b51fd13e16f29d4fc1f556cb995a482683bb17c1
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Copy the compiled headers of bpftool and libbpf to dev output
As they will be needed in rust schedulers
---
 pkgs/os-specific/linux/scx/scx_cscheds.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/os-specific/linux/scx/scx_cscheds.nix b/pkgs/os-specific/linux/scx/scx_cscheds.nix
index b26829e3db7f..a6e12b4abf6a 100644
--- a/pkgs/os-specific/linux/scx/scx_cscheds.nix
+++ b/pkgs/os-specific/linux/scx/scx_cscheds.nix
@@ -101,6 +101,17 @@ mkScxScheduler "c" {
     "stackprotector"
   ];
 
+  # We copy the compiled header files to the dev output
+  # These are needed for the rust schedulers
+  preInstall = ''
+    mkdir -p ${placeholder "dev"}/libbpf
+    mkdir -p ${placeholder "dev"}/bpftool
+    cp -r libbpf/* ${placeholder "dev"}/libbpf/
+    cp -r bpftool/* ${placeholder "dev"}/bpftool/
+  '';
+
+  outputs = [ "bin" "dev" "out" ];
+
   meta = {
     description = "Sched-ext C userspace schedulers";
     longDescription = ''
