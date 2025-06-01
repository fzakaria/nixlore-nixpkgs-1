From: "lelgenio" <lelgenio@lelgenio.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] marge-bot: add updateScript
Date: Sun, 01 Jun 2025 06:53:27 +0000
Message-ID: <412847.patch.4db34059a341@nixpkgs.nixlore.dev>
In-Reply-To: <412847@nixpkgs.nixlore.dev>
References: <412847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412847/commits/4db34059a341493677ed3e73154d7b6a70c04380
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/marge-bot/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ma/marge-bot/package.nix b/pkgs/by-name/ma/marge-bot/package.nix
index a05005622895..bb2b13f01457 100644
--- a/pkgs/by-name/ma/marge-bot/package.nix
+++ b/pkgs/by-name/ma/marge-bot/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitLab,
   git,
   openssh,
+  nix-update-script,
 }:
 
 python3.pkgs.buildPythonApplication rec {
@@ -48,6 +49,8 @@ python3.pkgs.buildPythonApplication rec {
 
   pythonImportsCheck = [ "marge" ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     description = "Merge bot for GitLab";
     homepage = "https://gitlab.com/marge-org/marge-bot";
