From: "Qiming Chu" <cchuqiming@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hal-hardware-analyzer: fix darwin build
Date: Mon, 31 Mar 2025 05:13:27 +0000
Message-ID: <394802.patch.5b311ec850f0@nixpkgs.nixlore.dev>
In-Reply-To: <394802@nixpkgs.nixlore.dev>
References: <394802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394802/commits/5b311ec850f0d2708fce3a06514335f3f6bba05f
X-GitHub-Login: Emin017
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Qiming Chu <cchuqiming@gmail.com>
---
 .../electronics/hal-hardware-analyzer/default.nix   |  1 +
 .../resynthesis-fix-narrowing-conversion.patch      | 13 +++++++++++++
 2 files changed, 14 insertions(+)
 create mode 100644 pkgs/applications/science/electronics/hal-hardware-analyzer/resynthesis-fix-narrowing-conversion.patch

diff --git a/pkgs/applications/science/electronics/hal-hardware-analyzer/default.nix b/pkgs/applications/science/electronics/hal-hardware-analyzer/default.nix
index 1f42d5ae2a62..cfb13ffab886 100644
--- a/pkgs/applications/science/electronics/hal-hardware-analyzer/default.nix
+++ b/pkgs/applications/science/electronics/hal-hardware-analyzer/default.nix
@@ -47,6 +47,7 @@ stdenv.mkDerivation rec {
       hash = "sha256-bjbW4pr04pP0TCuSdzPcV8h6LbLWMvdGSf61RL9Ju6E=";
     })
     ./4.4.1-newer-spdlog-fmt-compat.patch
+    ./resynthesis-fix-narrowing-conversion.patch
   ];
 
   # make sure bundled dependencies don't get in the way - install also otherwise
diff --git a/pkgs/applications/science/electronics/hal-hardware-analyzer/resynthesis-fix-narrowing-conversion.patch b/pkgs/applications/science/electronics/hal-hardware-analyzer/resynthesis-fix-narrowing-conversion.patch
new file mode 100644
index 000000000000..58160330cd06
--- /dev/null
+++ b/pkgs/applications/science/electronics/hal-hardware-analyzer/resynthesis-fix-narrowing-conversion.patch
@@ -0,0 +1,13 @@
+diff --git a/plugins/resynthesis/src/resynthesis.cpp b/plugins/resynthesis/src/resynthesis.cpp
+index 7a7e404114f..f2889667af8 100644
+--- a/plugins/resynthesis/src/resynthesis.cpp
++++ b/plugins/resynthesis/src/resynthesis.cpp
+@@ -1058,7 +1058,7 @@ namespace hal
+             // delete the created directory and the contained files
+             std::filesystem::remove_all(base_path);
+ 
+-            return OK(subgraph.size());
++            return OK(static_cast<unsigned int>(subgraph.size()));
+         }
+ 
+         Result<u32> resynthesize_subgraph_of_type(Netlist* nl, const std::vector<const GateType*>& gate_types, GateLibrary* target_gl)
