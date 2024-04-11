From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Build Nixpkgs manual when nixdoc changes
Date: Thu, 11 Apr 2024 11:25:27 +0000
Message-ID: <303330.patch.3b26d563c53a@nixpkgs.nixlore.dev>
In-Reply-To: <303330@nixpkgs.nixlore.dev>
References: <303330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303330/commits/3b26d563c53acd716d5c15a0c7b0ff126a2a1625
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because this wasn't done previously, a PR was merged that broke the
build: https://github.com/NixOS/nixpkgs/pull/302990#issuecomment-2049471406
---
 .github/workflows/manual-nixpkgs.yml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/.github/workflows/manual-nixpkgs.yml b/.github/workflows/manual-nixpkgs.yml
index fafdfc1c6bf0..b56d89eccd61 100644
--- a/.github/workflows/manual-nixpkgs.yml
+++ b/.github/workflows/manual-nixpkgs.yml
@@ -9,6 +9,7 @@ on:
     paths:
       - 'doc/**'
       - 'lib/**'
+      - 'pkgs/tools/nix/nixdoc/**'
 
 jobs:
   nixpkgs:
