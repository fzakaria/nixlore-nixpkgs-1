From: "Daniel Kilimnik" <daniel@neodyme.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-hookshot: add updateScript
Date: Wed, 18 Dec 2024 09:55:07 +0000
Message-ID: <366107.patch.bdf5bb03efd4@nixpkgs.nixlore.dev>
In-Reply-To: <366107@nixpkgs.nixlore.dev>
References: <366107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366107/commits/bdf5bb03efd41ffc89940c11b619129c75c13bd9
X-GitHub-Login: kilimnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/matrix-hookshot/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ma/matrix-hookshot/package.nix b/pkgs/by-name/ma/matrix-hookshot/package.nix
index 4b418ff20d1d..30ab8b2f4d59 100644
--- a/pkgs/by-name/ma/matrix-hookshot/package.nix
+++ b/pkgs/by-name/ma/matrix-hookshot/package.nix
@@ -79,6 +79,8 @@ mkYarnPackage rec {
 
   doDist = false;
 
+  passthru.updateScript = ./update.sh;
+
   meta = with lib; {
     description = "Bridge between Matrix and multiple project management services, such as GitHub, GitLab and JIRA";
     mainProgram = "matrix-hookshot";
