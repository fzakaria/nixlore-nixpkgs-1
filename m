From: "SomeoneSerge" <else@someonex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] lib.licenses.nvidiaProprietary: init
Date: Tue, 13 May 2025 12:01:41 +0000
Message-ID: <406740.patch.79a4d1a17fc5@nixpkgs.nixlore.dev>
In-Reply-To: <406740@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740/commits/79a4d1a17fc5df9c488986ee5c9f91ab1327ef56
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Certain pieces of software (wrap, trt) published by nvidia
are published without an actual license text granting any explicit rights,
but with an spdxId in e.g. headers; public comments suggest that this is
a catch-all copyright notice; I propose we model this as a separate entry
in lib.licenses, explicitly citing the spdxId, and separate from cuda licenses
---
 lib/licenses.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 1b8e34eaa4e3..ef090cfe5b3c 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -1058,6 +1058,17 @@ lib.mapAttrs mkLicense (
       redistributable = true;
     };
 
+    # A catch-all copyright notice, usually not granting any rights.
+    # Appears e.g. in TensorRT, warp.
+    nvidiaProprietary = {
+      shortName = "NvidiaProprietary";
+      fullName = "NVIDIA Copyright Notice";
+      spdxId = "LicenseRef-NvidiaProprietary";
+      url = null;
+      free = false;
+      redistributable = false;
+    };
+
     obsidian = {
       fullName = "Obsidian End User Agreement";
       url = "https://obsidian.md/eula";
