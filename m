From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] playwright-driver: fix eval on Nix 2.3
Date: Mon, 07 Oct 2024 15:43:17 +0000
Message-ID: <347114.patch.72c938e77a82@nixpkgs.nixlore.dev>
In-Reply-To: <347114@nixpkgs.nixlore.dev>
References: <347114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347114/commits/72c938e77a82314315aa1760e154bdc4cb868af7
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/playwright/driver.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/web/playwright/driver.nix b/pkgs/development/web/playwright/driver.nix
index 12db713de82d..1058a61d48fb 100644
--- a/pkgs/development/web/playwright/driver.nix
+++ b/pkgs/development/web/playwright/driver.nix
@@ -245,7 +245,7 @@ let
             # TODO check platform for revisionOverrides
             "${name}-${value.revision}"
             (
-              callPackage ./${name}.nix (
+              callPackage (./. + "/${name}.nix") (
                 {
                   inherit suffix system throwSystem;
                   inherit (value) revision;
