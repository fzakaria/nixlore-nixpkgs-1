From: "LuoChen" <luochen1990@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-webui: add passthru.updateScript
Date: Mon, 14 Oct 2024 06:34:11 +0000
Message-ID: <348459.patch.00ad4c2108f0@nixpkgs.nixlore.dev>
In-Reply-To: <348459@nixpkgs.nixlore.dev>
References: <348459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348459/commits/00ad4c2108f056a94a27a9deee8707aebda32cb9
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/open-webui/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/op/open-webui/package.nix b/pkgs/by-name/op/open-webui/package.nix
index f7ad046330e8..0dc4d5725708 100644
--- a/pkgs/by-name/op/open-webui/package.nix
+++ b/pkgs/by-name/op/open-webui/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   python3,
   nixosTests,
+  nix-update-script,
 }:
 let
   pname = "open-webui";
@@ -141,6 +142,8 @@ python3.pkgs.buildPythonApplication rec {
     inherit (nixosTests) open-webui;
   };
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Comprehensive suite for LLMs with a user-friendly WebUI";
     homepage = "https://github.com/open-webui/open-webui";
