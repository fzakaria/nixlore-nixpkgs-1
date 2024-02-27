From: "Daniel Burgess" <dan@djburgess.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] VulkanMemoryAllocator: init at 3.0.1
Date: Tue, 27 Feb 2024 17:33:35 +0000
Message-ID: <291890.patch.8fa8bd3aa42e@nixpkgs.nixlore.dev>
In-Reply-To: <291890@nixpkgs.nixlore.dev>
References: <291890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291890/commits/8fa8bd3aa42eb16b9549b9383aa768e0118f52af
X-GitHub-Login: djburgess31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

VulkanMemoryAllocator: removed trailing whitespace
---
 maintainers/maintainer-list.nix               |  6 ++++
 .../vu/VulkanMemoryAllocator/package.nix      | 31 +++++++++++++++++++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/vu/VulkanMemoryAllocator/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b27cf6166f6a..a052eedae72d 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4948,6 +4948,12 @@
     githubId = 523628;
     name = "Jonathan Strickland";
   };
+  djburgess = {
+    email = "dan@djburgess.co.uk";
+    github = "djburgess31";
+    githubId = 42656279;
+    name = "Daniel Burgess";
+  };
   Dje4321 = {
     email = "dje4321@gmail.com";
     github = "dje4321";
diff --git a/pkgs/by-name/vu/VulkanMemoryAllocator/package.nix b/pkgs/by-name/vu/VulkanMemoryAllocator/package.nix
new file mode 100644
index 000000000000..6ab12ac1e529
--- /dev/null
+++ b/pkgs/by-name/vu/VulkanMemoryAllocator/package.nix
@@ -0,0 +1,31 @@
+{ lib, stdenv, fetchFromGitHub, cmake, gcc12, vulkan-headers, vulkan-loader }:
+
+stdenv.mkDerivation rec {
+  pname = "VulkanMemoryAllocator";
+  version = "3.0.1";
+
+  nativeBuildInputs = [
+    cmake
+    gcc12
+  ];
+
+  buildInputs = [
+    vulkan-headers
+    vulkan-loader
+  ];
+
+  src = fetchFromGitHub {
+    owner = "GPUOpen-LibrariesAndSDKs";
+    repo = "VulkanMemoryAllocator";
+    rev = "v${version}";
+    hash = "sha256-urUebQaPTgCECmm4Espri1HqYGy0ueAqTBu/VSiX/8I=";
+  };
+
+  meta = with lib; {
+    description = "Easy to integrate Vulkan memory allocation library.";
+    homepage    = "https://gpuopen.com/vulkan-memory-allocator/";
+    platforms   = platforms.unix ++ platforms.windows;
+    license     = licenses.mit;
+    maintainers = [ maintainers.djburgess ];
+  };
+}
