From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xwayland: fix building with llvm
Date: Sun, 19 Jan 2025 03:04:35 +0000
Message-ID: <374946.patch.fdfe5b9458a6@nixpkgs.nixlore.dev>
In-Reply-To: <374946@nixpkgs.nixlore.dev>
References: <374946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374946/commits/fdfe5b9458a6e579879e254a0490b68502926523
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/x11/xorg/xwayland.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/x11/xorg/xwayland.nix b/pkgs/servers/x11/xorg/xwayland.nix
index eb46bb349a43..213251994f79 100644
--- a/pkgs/servers/x11/xorg/xwayland.nix
+++ b/pkgs/servers/x11/xorg/xwayland.nix
@@ -23,7 +23,8 @@
   libXt,
   libdrm,
   libtirpc,
-  withLibunwind ? true,
+  # Disable withLibunwind as LLVM's libunwind will conflict and does not support the right symbols.
+  withLibunwind ? !(stdenv.hostPlatform.useLLVM or false),
   libunwind,
   libxcb,
   libxkbfile,
