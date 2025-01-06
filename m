From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] duplicity: fix darwin build
Date: Mon, 06 Jan 2025 18:40:43 +0000
Message-ID: <371517.patch.72fec780c6fb@nixpkgs.nixlore.dev>
In-Reply-To: <371517@nixpkgs.nixlore.dev>
References: <371517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371517/commits/72fec780c6fb5105efcb80e7ebb1a5a1a6f405e3
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/duplicity/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/du/duplicity/package.nix b/pkgs/by-name/du/duplicity/package.nix
index 1b2e9ed23c2b..bd0a0d618aec 100644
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
