From: "jayay" <meine-adresse@live.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnatprove: mute warnings about type conversion for aarch64
Date: Fri, 28 Mar 2025 19:53:38 +0000
Message-ID: <394093.patch.5f7505bb23f6@nixpkgs.nixlore.dev>
In-Reply-To: <394093@nixpkgs.nixlore.dev>
References: <394093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394093/commits/5f7505bb23f6089f359979baa4bb1e520139f925
X-GitHub-Login: jayay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0002-mute-aarch64-warnings.patch          | 22 +++++++++++++++++++
 .../ada-modules/gnatprove/default.nix         |  3 +++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/ada-modules/gnatprove/0002-mute-aarch64-warnings.patch

diff --git a/pkgs/development/ada-modules/gnatprove/0002-mute-aarch64-warnings.patch b/pkgs/development/ada-modules/gnatprove/0002-mute-aarch64-warnings.patch
new file mode 100644
index 000000000000..febe5daab9a4
--- /dev/null
+++ b/pkgs/development/ada-modules/gnatprove/0002-mute-aarch64-warnings.patch
@@ -0,0 +1,22 @@
+--- a/src/counterexamples/ce_parsing.adb	2025-03-14 21:48:15.657409808 +0100
++++ b/src/counterexamples/ce_parsing.adb	2025-03-14 22:04:32.114664704 +0100
+@@ -975,6 +975,9 @@
+                elsif Is_Extended_Precision_Floating_Point_Type (Ty) then
+                   pragma Assert (Size (Exp) = 15);
+                   pragma Assert (Size (Significand) = 63);
++                  pragma Warnings (Off, "assertion will fail at run time");
++                  pragma Warnings (Off,
++                      "types for unchecked conversion have different sizes");
+                   declare
+                      package P is new Parse_Conversion
+                        (Interfaces.Unsigned_128, Long_Long_Float);
+@@ -983,6 +986,9 @@
+                   begin
+                      return (Float_K, (Extended_K, F));
+                   end;
++                  pragma Warnings (On,
++                      "types for unchecked conversion have different sizes");
++                  pragma Warnings (On, "assertion will fail at run time");
+                else
+                   raise Program_Error;
+                end if;
diff --git a/pkgs/development/ada-modules/gnatprove/default.nix b/pkgs/development/ada-modules/gnatprove/default.nix
index 405e3bc1e944..a7af40beae30 100644
--- a/pkgs/development/ada-modules/gnatprove/default.nix
+++ b/pkgs/development/ada-modules/gnatprove/default.nix
@@ -56,6 +56,9 @@ let
       patches = [
         # Disable Coq related targets which are missing in the fsf-14 branch
         ./0001-fix-install.patch
+
+        # Suppress warnings on aarch64: https://github.com/AdaCore/spark2014/issues/54
+        ./0002-mute-aarch64-warnings.patch
       ];
       commit_date = "2024-01-11";
     };
