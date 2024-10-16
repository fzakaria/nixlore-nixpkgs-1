From: "Cole Helbling" <cole.e.helbling@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ci/basic-eval: check that flake outputs are valid
Date: Wed, 16 Oct 2024 15:59:51 +0000
Message-ID: <349076.patch.705fdd9ccc0f@nixpkgs.nixlore.dev>
In-Reply-To: <349076@nixpkgs.nixlore.dev>
References: <349076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349076/commits/705fdd9ccc0f8dccade08344cdfb75593b7f91d0
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/basic-eval.yml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/.github/workflows/basic-eval.yml b/.github/workflows/basic-eval.yml
index 5a8f20eb711d..b3a85c297925 100644
--- a/.github/workflows/basic-eval.yml
+++ b/.github/workflows/basic-eval.yml
@@ -26,5 +26,6 @@ jobs:
         # This cache is for the nixpkgs repo checks and should not be trusted or used elsewhere.
         name: nixpkgs-ci
         signingKey: '${{ secrets.CACHIX_SIGNING_KEY }}'
+    - run: nix --experimental-features 'nix-command flakes' flake check --all-systems --no-build
     # explicit list of supportedSystems is needed until aarch64-darwin becomes part of the trunk jobset
     - run: nix-build pkgs/top-level/release.nix -A release-checks --arg supportedSystems '[ "aarch64-darwin" "aarch64-linux" "x86_64-linux" "x86_64-darwin"  ]'
