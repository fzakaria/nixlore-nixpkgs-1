From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xen: fix XSA 462 description formatting
Date: Thu, 10 Oct 2024 21:59:36 +0000
Message-ID: <347810.patch.aaa4953b20f4@nixpkgs.nixlore.dev>
In-Reply-To: <347810@nixpkgs.nixlore.dev>
References: <347810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347810/commits/aaa4953b20f41352a18e602cfb6270076452db79
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The newlines break the markdown quote in the longDescription.

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/build-support/xen/patches.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/build-support/xen/patches.nix b/pkgs/build-support/xen/patches.nix
index 66ca02e52dd9..7b8395154f28 100644
--- a/pkgs/build-support/xen/patches.nix
+++ b/pkgs/build-support/xen/patches.nix
@@ -142,14 +142,11 @@ in
       In x86's APIC (Advanced Programmable Interrupt Controller) architecture,
       error conditions are reported in a status register.  Furthermore, the OS
       can opt to receive an interrupt when a new error occurs.
-
       It is possible to configure the error interrupt with an illegal vector,
       which generates an error when an error interrupt is raised.
-
       This case causes Xen to recurse through vlapic_error().  The recursion
       itself is bounded; errors accumulate in the the status register and only
       generate an interrupt when a new status bit becomes set.
-
       However, the lock protecting this state in Xen will try to be taken
       recursively, and deadlock.
     '';
