From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/41] nixos-rebuild-ng: set capture_output=True to cleanup_ssh
Date: Fri, 29 Nov 2024 20:14:24 +0000
Message-ID: <360215.patch.fb5178c3c512@nixpkgs.nixlore.dev>
In-Reply-To: <360215@nixpkgs.nixlore.dev>
References: <360215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360215/commits/fb5178c3c512b3f29d35548b62cce5b74e4651c1
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ni/nixos-rebuild-ng/src/nixos_rebuild/process.py        | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
index 946cc70f6a69..07d01c6f121b 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
@@ -71,8 +71,10 @@ class RunKwargs(TypedDict, total=False):
 def cleanup_ssh() -> None:
     "Close SSH ControlMaster connection."
     for ctrl in TMPDIR_PATH.glob("ssh-*"):
-        subprocess.run(
-            ["ssh", "-o", f"ControlPath={ctrl}", "-O", "exit", "dummyhost"], check=False
+        run_wrapper(
+            ["ssh", "-o", f"ControlPath={ctrl}", "-O", "exit", "dummyhost"],
+            check=False,
+            capture_output=True,
         )
     TMPDIR.cleanup()
 
