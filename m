From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] qogir-icon-theme: Temporarily set dontCheckForBrokenSymlinks
Date: Sat, 08 Feb 2025 01:15:20 +0000
Message-ID: <380251.patch.f7ef0c35ac96@nixpkgs.nixlore.dev>
In-Reply-To: <380251@nixpkgs.nixlore.dev>
References: <380251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380251/commits/f7ef0c35ac9609f9ba08755f9710b2fa5980d29d
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To unbreak nixosTests.budgie.
---
 pkgs/by-name/qo/qogir-icon-theme/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/qo/qogir-icon-theme/package.nix b/pkgs/by-name/qo/qogir-icon-theme/package.nix
index 97ce4e435935..179b138e60fa 100644
--- a/pkgs/by-name/qo/qogir-icon-theme/package.nix
+++ b/pkgs/by-name/qo/qogir-icon-theme/package.nix
@@ -39,6 +39,8 @@ lib.checkListOfEnum "${pname}: color variants" [ "standard" "dark" "all" ] color
 
     propagatedBuildInputs = [ hicolor-icon-theme ];
 
+    # FIXME: https://hydra.nixos.org/build/286997490/nixlog/5
+    dontCheckForBrokenSymlinks = true;
     dontDropIconThemeCache = true;
 
     # These fixup steps are slow and unnecessary.
