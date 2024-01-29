From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/systems: add microblaze-embedded
Date: Mon, 29 Jan 2024 22:07:33 +0000
Message-ID: <284848.patch.cfcd7de41d7a@nixpkgs.nixlore.dev>
In-Reply-To: <284848@nixpkgs.nixlore.dev>
References: <284848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284848/commits/cfcd7de41d7aa4da2fa655604e925dfdbe64f0c7
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds a new target for `pkgsCross` that can be used for building
freestanding code for microblaze targets (e.g. Xilinx PMU firmware).
---
 lib/systems/examples.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index 75578b974945..b16445eadfea 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -235,6 +235,11 @@ rec {
     libc = "newlib";
   };
 
+  microblaze-embedded = {
+    config = "microblazeel-none-elf";
+    libc = "newlib";
+  };
+
   #
   # Redox
   #
