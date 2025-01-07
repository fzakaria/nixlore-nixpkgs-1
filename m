From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] duplicity: fix darwin build
Date: Tue, 07 Jan 2025 12:48:29 +0000
Message-ID: <371784.patch.f8f14ebdcd1a@nixpkgs.nixlore.dev>
In-Reply-To: <371784@nixpkgs.nixlore.dev>
References: <371784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371784/commits/f8f14ebdcd1a1de3f2552f1bc704739ff5714ba9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 72fec780c6fb5105efcb80e7ebb1a5a1a6f405e3)
---
 pkgs/by-name/du/duplicity/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/du/duplicity/package.nix b/pkgs/by-name/du/duplicity/package.nix
index 6417b0b8f1db..22d63faff7ea 100644
--- a/pkgs/by-name/du/duplicity/package.nix
+++ b/pkgs/by-name/du/duplicity/package.nix
@@ -49,9 +49,6 @@ let
           --replace-fail /var/log /test/log
         substituteInPlace testing/unit/test_selection.py \
           --replace-fail /usr/bin /dev
-        # don't use /tmp/ in tests
-        substituteInPlace duplicity/backends/_testbackend.py \
-          --replace-fail '"/tmp/' 'os.environ.get("TMPDIR")+"/'
       '';
 
     disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
