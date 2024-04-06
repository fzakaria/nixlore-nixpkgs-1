From: "Will Bush" <will.g.bush@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Limit check-by-name checks to specific paths
Date: Sat, 06 Apr 2024 23:52:26 +0000
Message-ID: <302218.patch.e90ba0c68bbe@nixpkgs.nixlore.dev>
In-Reply-To: <302218@nixpkgs.nixlore.dev>
References: <302218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302218/commits/e90ba0c68bbe31b38206b6a203b33a912a823c97
X-GitHub-Login: willbush
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/check-by-name.yml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/.github/workflows/check-by-name.yml b/.github/workflows/check-by-name.yml
index bdc223e3d32c..1d9701a551a6 100644
--- a/.github/workflows/check-by-name.yml
+++ b/.github/workflows/check-by-name.yml
@@ -15,6 +15,9 @@ on:
     # this PR action is fairly quick, and PR's don't get edited that often,
     # so it shouldn't be a problem
     types: [opened, synchronize, reopened, edited]
+    paths:
+      - "pkgs/top-level/all-packages.nix"
+      - "pkgs/by-name/**"
 
 permissions:
   # We need this permission to cancel the workflow run if there's a merge conflict
