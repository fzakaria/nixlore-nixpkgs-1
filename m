From: "Martin Weinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update pkgs/tools/admin/awscli2/default.nix
Date: Thu, 23 Nov 2023 02:03:52 +0000
Message-ID: <269351.patch.fdbac844f8d4@nixpkgs.nixlore.dev>
In-Reply-To: <269351@nixpkgs.nixlore.dev>
References: <269351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269351/commits/fdbac844f8d407b2971f2a0ede3d698818f740e6
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: André Vitor de Lima Matos <andre.vmatos@gmail.com>
(cherry picked from commit f0e3f65b0234230e50847e61d74e19ac96a4f756)
---
 pkgs/tools/admin/awscli2/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/admin/awscli2/default.nix b/pkgs/tools/admin/awscli2/default.nix
index f8a8f108c562..bc9db9b0282e 100644
--- a/pkgs/tools/admin/awscli2/default.nix
+++ b/pkgs/tools/admin/awscli2/default.nix
@@ -21,7 +21,8 @@ let
       });
       urllib3 = prev.urllib3.overridePythonAttrs (prev: rec {
         pyproject = true;
-        nativeBuildInputs = with python3.pkgs; [
+        version = "1.26.18";
+        nativeBuildInputs = with final; [
           setuptools
         ];
         src = prev.src.override {
