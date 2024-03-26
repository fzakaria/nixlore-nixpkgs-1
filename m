From: "Jeremy Wall" <jeremy@marzhillstudios.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] podman: Remove mac helper message
Date: Tue, 26 Mar 2024 20:41:56 +0000
Message-ID: <299302.patch.6cdc09e684ea@nixpkgs.nixlore.dev>
In-Reply-To: <299302@nixpkgs.nixlore.dev>
References: <299302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299302/commits/6cdc09e684ea3fb6b6a7807127745747806aac69
X-GitHub-Login: zaphar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../podman/rm-podman-mac-helper-msg.patch        | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/virtualization/podman/rm-podman-mac-helper-msg.patch b/pkgs/applications/virtualization/podman/rm-podman-mac-helper-msg.patch
index 179ce41f02b2..3f994f10f23f 100644
--- a/pkgs/applications/virtualization/podman/rm-podman-mac-helper-msg.patch
+++ b/pkgs/applications/virtualization/podman/rm-podman-mac-helper-msg.patch
@@ -2,18 +2,18 @@ diff --git a/pkg/machine/machine_common.go b/pkg/machine/machine_common.go
 index 4e43dd54c..a981d93bf 100644
 --- a/pkg/machine/machine_common.go
 +++ b/pkg/machine/machine_common.go
-@@ -127,14 +127,6 @@ address can't be used by podman. `
- 
+@@ -60,14 +60,7 @@ address can't be used by podman. `
+
  				if len(helper) < 1 {
- 					fmt.Print(fmtString)
+					fmt.Print(fmtString)
 -				} else {
 -					fmtString += `If you would like to install it, run the following commands:
 -
 -        sudo %s install
 -        podman machine stop%[2]s; podman machine start%[2]s
 -
--                `
--					fmt.Printf(fmtString, helper, suffix)
- 				}
- 			case MachineLocal:
- 				fmt.Printf("\nAnother process was listening on the default Docker API socket address.\n")
+-`
+					fmt.Printf(fmtString, helper, suffix)
+				}
+			case MachineLocal:
+				fmt.Printf("\nAnother process was listening on the default Docker API socket address.\n")
