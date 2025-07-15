From: =?utf-8?q?Fabian_M=C3=B6ller?= <fabianm88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresql.withPackages: propagate out from dev output
Date: Tue, 15 Jul 2025 10:46:42 +0000
Message-ID: <425384.patch.078f0f61c328@nixpkgs.nixlore.dev>
In-Reply-To: <425384@nixpkgs.nixlore.dev>
References: <425384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425384/commits/078f0f61c328788aabbcb9465cb299eaeefe5dfe
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/generic.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
index 127a346dbf14..1f1e232f3025 100644
--- a/pkgs/servers/sql/postgresql/generic.nix
+++ b/pkgs/servers/sql/postgresql/generic.nix
@@ -671,6 +671,9 @@ let
               substitute "${lib.getDev postgresql}/nix-support/pg_config.env" "$dev/nix-support/pg_config.env" \
                 --replace-fail "${postgresql}" "$out" \
                 --replace-fail "${postgresql.man}" "$out"
+
+              # populate nix-support/propagated-build-inputs
+              eval fixupPhase
             '';
 
           passthru = {
