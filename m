From: "Shawn8901" <shawn8901@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/fileSystems: omit swap comment if there are no swapDevices
Date: Tue, 14 Jan 2025 21:32:42 +0000
Message-ID: <373857.patch.faadb5162c4b@nixpkgs.nixlore.dev>
In-Reply-To: <373857@nixpkgs.nixlore.dev>
References: <373857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373857/commits/faadb5162c4b973a3d510d85c48c2fdd47e80c99
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/filesystems.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
index f98ef3304635..9afb2e45334f 100644
--- a/nixos/modules/tasks/filesystems.nix
+++ b/nixos/modules/tasks/filesystems.nix
@@ -400,7 +400,7 @@ in
         # Filesystems.
         ${makeFstabEntries fileSystems {}}
 
-        # Swap devices.
+        ${lib.optionalString (config.swapDevices != []) "# Swap devices."}
         ${flip concatMapStrings config.swapDevices (sw:
             "${sw.realDevice} none swap ${swapOptions sw}\n"
         )}
