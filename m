From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib/modules: improve mismatching class error mesage
Date: Mon, 27 Jan 2025 16:32:28 +0000
Message-ID: <377345.patch.5c35166b7135@nixpkgs.nixlore.dev>
In-Reply-To: <377345@nixpkgs.nixlore.dev>
References: <377345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377345/commits/5c35166b71353cb32c89e344ba78c37c6d82ff0f
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 79b8f25c2f43..4d2d8e0b08b6 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -367,7 +367,14 @@ let
             if m._class == null || m._class == class
             then m
             else
-              throw "The module ${m._file or m.key} was imported into ${class} instead of ${m._class}."
+              throw ''
+                The module `${m._file or m.key}` (class: ${lib.strings.escapeNixString m._class}) cannot be imported into a module evaluation that expects class ${lib.strings.escapeNixString class}.
+
+                Help:
+                - Ensure that you are importing the correct module.
+                - Verify that the module's `_class`, ${lib.strings.escapeNixString m._class} matches the expected `class` ${lib.strings.escapeNixString class}.
+                - If you are using a custom class, make sure it is correctly defined and used consistently across your modules.
+              ''
         else
           m: m;
 
