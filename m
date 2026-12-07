From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.memprof-limits:_mark_as_broken_for_OC?= =?utf-8?q?aml_5.0=E2=80=935.2?=
Date: Mon, 07 Dec 2026 10:23:15 +0000
Message-ID: <598694.patch.e014a3021e93@nixpkgs.nixlore.dev>
In-Reply-To: <598694@nixpkgs.nixlore.dev>
References: <598694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598694/commits/e014a3021e93b077d2e6b46adc523d20d6b28233
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/memprof-limits/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/ocaml-modules/memprof-limits/default.nix b/pkgs/development/ocaml-modules/memprof-limits/default.nix
index 93238d5ed187..596ca8551e61 100644
--- a/pkgs/development/ocaml-modules/memprof-limits/default.nix
+++ b/pkgs/development/ocaml-modules/memprof-limits/default.nix
@@ -25,5 +25,6 @@ buildDunePackage (finalAttrs: {
     description = "Memory limits, allocation limits, and thread cancellation for OCaml";
     license = lib.licenses.lgpl3;
     maintainers = with lib.maintainers; [ alizter ];
+    broken = lib.versionAtLeast ocaml.version "5.0" && lib.versionOlder ocaml.version "5.3";
   };
 })
