From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] cudaPackages.driver_assistant: mark as unsupported
Date: Mon, 12 May 2025 18:30:15 +0000
Message-ID: <406531.patch.a018d736978a@nixpkgs.nixlore.dev>
In-Reply-To: <406531@nixpkgs.nixlore.dev>
References: <406531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406531/commits/a018d736978adf55e1b8f7bf79e736cd6d042573
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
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
