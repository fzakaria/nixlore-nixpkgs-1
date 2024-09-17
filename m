From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Test: eval overhead with origF in makeOverridable
Date: Tue, 17 Sep 2024 08:59:47 +0000
Message-ID: <342490.patch.5293dcdb3415@nixpkgs.nixlore.dev>
In-Reply-To: <342490@nixpkgs.nixlore.dev>
References: <342490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342490/commits/5293dcdb3415748aefa9b206b7e38eefdd822f27
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/customisation.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index bcdc94f3c4c3..1ecd457a8e91 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -148,6 +148,7 @@ rec {
       if isAttrs result then
         result // {
           override = overrideArgs;
+          __origF = f;
           overrideDerivation = fdrv: overrideResult (x: overrideDerivation x fdrv);
           ${if result ? overrideAttrs then "overrideAttrs" else null} = fdrv:
             overrideResult (x: x.overrideAttrs fdrv);
