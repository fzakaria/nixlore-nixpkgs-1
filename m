From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] musl: add lib.teams.musl.members to maintainers
Date: Fri, 19 Jul 2024 02:41:21 +0000
Message-ID: <328327.patch.7fe97b878cd2@nixpkgs.nixlore.dev>
In-Reply-To: <328327@nixpkgs.nixlore.dev>
References: <328327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328327/commits/7fe97b878cd2e472d8d9a9fb8077f43d9b326484
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/musl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mu/musl/package.nix b/pkgs/by-name/mu/musl/package.nix
index d8922bdb1ea5..eeaeb5fef03e 100644
--- a/pkgs/by-name/mu/musl/package.nix
+++ b/pkgs/by-name/mu/musl/package.nix
@@ -165,10 +165,10 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     changelog = "https://git.musl-libc.org/cgit/musl/tree/WHATSNEW?h=v${finalAttrs.version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
+    maintainers = lib.teams.musl.members ++ (with lib.maintainers; [
       AndersonTorres
       thoughtpolice
-    ];
+    ]);
     platforms = [
       "aarch64-linux"
       "armv5tel-linux"
