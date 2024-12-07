From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] ci/eval: fix compare label assignment
Date: Sat, 07 Dec 2024 23:47:51 +0000
Message-ID: <362977.patch.1b4bb8e34058@nixpkgs.nixlore.dev>
In-Reply-To: <362977@nixpkgs.nixlore.dev>
References: <362977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362977/commits/1b4bb8e34058a84ace4ab584ec0bb217b69e0280
X-GitHub-Login: nikolaizombie1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/eval/compare/utils.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/ci/eval/compare/utils.nix b/ci/eval/compare/utils.nix
index 22353499d699..2794b5eda4ec 100644
--- a/ci/eval/compare/utils.nix
+++ b/ci/eval/compare/utils.nix
@@ -113,6 +113,8 @@ rec {
           "0"
         else if rebuildCount <= 10 then
           "1-10"
+        else if rebuildCount <= 100 then
+          "11-100"
         else if rebuildCount <= 500 then
           "101-500"
         else if rebuildCount <= 1000 then
