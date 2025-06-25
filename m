From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.systems.inspect.patterns: init isAbiElfv1
Date: Wed, 25 Jun 2025 16:56:22 +0000
Message-ID: <419970.patch.9da50e231557@nixpkgs.nixlore.dev>
In-Reply-To: <419970@nixpkgs.nixlore.dev>
References: <419970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419970/commits/9da50e2315570f747bac438e2ee0be6b444aa0df
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/inspect.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
index 82fd289e075c..efc02d79f9c8 100644
--- a/lib/systems/inspect.nix
+++ b/lib/systems/inspect.nix
@@ -64,6 +64,11 @@ rec {
         bits = 64;
       };
     };
+    isAbiElfv1 = {
+      abi = {
+        abi = "elfv1";
+      };
+    };
     # This ABI is the default in NixOS PowerPC64 BE, but not on mainline GCC,
     # so it sometimes causes issues in certain packages that makes the wrong
     # assumption on the used ABI.
