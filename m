From: "Adam Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nuke-references: add meta.mainProgram
Date: Fri, 05 Jan 2024 20:04:32 +0000
Message-ID: <278996.patch.b4c0220a220f@nixpkgs.nixlore.dev>
In-Reply-To: <278996@nixpkgs.nixlore.dev>
References: <278996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278996/commits/b4c0220a220f65e9aadf18d68b994833d6a7e887
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/nuke-references/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/nuke-references/default.nix b/pkgs/build-support/nuke-references/default.nix
index 8f02c559238e..4472d6eeddc1 100644
--- a/pkgs/build-support/nuke-references/default.nix
+++ b/pkgs/build-support/nuke-references/default.nix
@@ -38,4 +38,6 @@ stdenvNoCC.mkDerivation {
     shell = lib.getBin shell + (shell.shellPath or "");
     signingUtils = lib.optionalString darwinCodeSign signingUtils;
   };
+
+  meta.mainProgram = "nuke-refs";
 }
