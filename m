From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] apptainer, singularity: inherit meta.position from src
Date: Thu, 14 Mar 2024 09:07:55 +0000
Message-ID: <295828.patch.51bb52cb0c17@nixpkgs.nixlore.dev>
In-Reply-To: <295828@nixpkgs.nixlore.dev>
References: <295828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295828/commits/51bb52cb0c17faab3896f37c4193fac3b17b191c
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/singularity/generic.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/virtualization/singularity/generic.nix b/pkgs/applications/virtualization/singularity/generic.nix
index f4371abdfd28..d6587a511db2 100644
--- a/pkgs/applications/virtualization/singularity/generic.nix
+++ b/pkgs/applications/virtualization/singularity/generic.nix
@@ -315,4 +315,8 @@ in
           { };
     };
   };
+  meta = previousAttrs.meta or { } // {
+    # Try to automate updating
+    inherit (finalAttrs.src.meta) position;
+  };
 })
