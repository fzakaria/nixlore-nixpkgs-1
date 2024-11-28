From: "Andreas Fuchs" <asf@boinkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Document the logic around X-NotSocketActivated in the manual
Date: Thu, 28 Nov 2024 02:46:05 +0000
Message-ID: <359724.patch.d95a8f5a13dd@nixpkgs.nixlore.dev>
In-Reply-To: <359724@nixpkgs.nixlore.dev>
References: <359724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359724/commits/d95a8f5a13dda838574cd1cb6196b767cf596a3f
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/development/unit-handling.section.md   | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/nixos/doc/manual/development/unit-handling.section.md b/nixos/doc/manual/development/unit-handling.section.md
index deb120b9fadd..709a55f934d6 100644
--- a/nixos/doc/manual/development/unit-handling.section.md
+++ b/nixos/doc/manual/development/unit-handling.section.md
@@ -58,11 +58,16 @@ checks:
     before the activation script is run. This behavior is different when the
     service is socket-activated, as outlined in the following steps.
 
-  - The last thing that is taken into account is whether the unit is a service
-    and socket-activated. If `X-StopIfChanged` is **not** set, the service
-    is **restart**ed with the others. If it is set, both the service and the
-    socket are **stop**ped and the socket is **start**ed, leaving socket
-    activation to start the service when it's needed.
+  - The last thing that is taken into account is whether the unit is a
+    service and socket-activated. A correspondence between a
+    `.service` and its `.socket` unit is detected automatically, but
+    services can **opt out** of that detection by setting
+    `X-NotSocketActivated` to `yes` in their `[Service]`
+    section. Otherwise, if `X-StopIfChanged` is **not** set, the
+    service is **restart**ed with the others. If it is set, both the
+    service and the socket are **stop**ped and the socket is
+    **start**ed, leaving socket activation to start the service when
+    it's needed.
 
 ## Sysinit reactivation {#sec-sysinit-reactivation}
 
