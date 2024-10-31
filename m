From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_lib/licenses:_mark_`watcom`_as_non=E2=80=90Free?=
Date: Thu, 31 Oct 2024 13:56:33 +0000
Message-ID: <352608.patch.f465662a11ba@nixpkgs.nixlore.dev>
In-Reply-To: <352608@nixpkgs.nixlore.dev>
References: <352608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352608/commits/f465662a11ba4658e35ba9d58d6ede9e01a98ebf
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 6ba244b88b82..291c66ea850e 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -1290,6 +1290,15 @@ lib.mapAttrs mkLicense ({
   watcom = {
     spdxId = "Watcom-1.0";
     fullName = "Sybase Open Watcom Public License 1.0";
+    # Despite being OSI‐approved, this licence is not considered FOSS
+    # by Debian, Fedora, or the FSF, due to an onerous restriction that
+    # requires publication of even privately‐deployed modifications.
+    # This violates the FSF’s freedom 3 and Debian’s “desert island
+    # test” and “dissident test”.
+    #
+    # See: <https://en.wikipedia.org/wiki/Sybase_Open_Watcom_Public_License>
+    free = false;
+    redistributable = true;
   };
 
   w3c = {
