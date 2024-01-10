From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/34] cuda-modules/setup-hooks/auto-add-cuda-compat-runpath-hook: collapse body like other setup hooks
Date: Wed, 10 Jan 2024 02:37:05 +0000
Message-ID: <279952.patch.37d2448db92b@nixpkgs.nixlore.dev>
In-Reply-To: <279952@nixpkgs.nixlore.dev>
References: <279952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279952/commits/37d2448db92b108b31d0e081cfc4e2d157d89ec3
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../setup-hooks/auto-add-cuda-compat-runpath-hook/default.nix   | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/cuda-modules/setup-hooks/auto-add-cuda-compat-runpath-hook/default.nix b/pkgs/development/cuda-modules/setup-hooks/auto-add-cuda-compat-runpath-hook/default.nix
index f253331fb24b..8209f02953c3 100644
--- a/pkgs/development/cuda-modules/setup-hooks/auto-add-cuda-compat-runpath-hook/default.nix
+++ b/pkgs/development/cuda-modules/setup-hooks/auto-add-cuda-compat-runpath-hook/default.nix
@@ -14,9 +14,7 @@ makeSetupHook
   {
     name = "auto-add-cuda-compat-runpath-hook";
     propagatedBuildInputs = [ autoFixElfFiles ];
-
     substitutions.libcudaPath = lib.optionalString flags.isJetsonBuild "${cuda_compat}/compat";
-
     meta = {
       broken = !flags.isJetsonBuild;
       badPlatforms = lib.optionals (cuda_compat == null) lib.platforms.all;
