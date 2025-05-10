From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] cudaPackages.driver_assistant: mark as unsupported
Date: Sat, 10 May 2025 01:33:31 +0000
Message-ID: <405751.patch.31bb324b6016@nixpkgs.nixlore.dev>
In-Reply-To: <405751@nixpkgs.nixlore.dev>
References: <405751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405751/commits/31bb324b6016844cae5e065713f082437014d45d
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/cuda-modules/fixups/driver_assistant.nix | 5 +++++
 1 file changed, 5 insertions(+)
 create mode 100644 pkgs/development/cuda-modules/fixups/driver_assistant.nix

diff --git a/pkgs/development/cuda-modules/fixups/driver_assistant.nix b/pkgs/development/cuda-modules/fixups/driver_assistant.nix
new file mode 100644
index 000000000000..e9c50b2f4eaf
--- /dev/null
+++ b/pkgs/development/cuda-modules/fixups/driver_assistant.nix
@@ -0,0 +1,5 @@
+_: prevAttrs: {
+  badPlatformsConditions = prevAttrs.badPlatformsConditions or { } // {
+    "Package is not supported; use drivers from linuxPackages" = true;
+  };
+}
