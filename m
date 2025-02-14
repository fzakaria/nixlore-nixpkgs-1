From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] ocamlPackages.asai: disable for OCaml < 5.2
Date: Fri, 14 Feb 2025 11:53:12 +0000
Message-ID: <382021.patch.441f9c0adf71@nixpkgs.nixlore.dev>
In-Reply-To: <382021@nixpkgs.nixlore.dev>
References: <382021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382021/commits/441f9c0adf71e01444502655f913b71469f70bc5
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/asai/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/ocaml-modules/asai/default.nix b/pkgs/development/ocaml-modules/asai/default.nix
index 2f58276684ab..2a5a59895b6e 100644
--- a/pkgs/development/ocaml-modules/asai/default.nix
+++ b/pkgs/development/ocaml-modules/asai/default.nix
@@ -9,6 +9,9 @@
 buildDunePackage rec {
   pname = "asai";
   version = "0.3.1";
+
+  minimalOCamlVersion = "5.2";
+
   src = fetchFromGitHub {
     owner = "RedPRL";
     repo = pname;
