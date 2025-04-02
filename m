From: "Cole Helbling" <cole.e.helbling@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ci/eval: check that flake outputs on all systems still evaluate
Date: Wed, 02 Apr 2025 15:45:05 +0000
Message-ID: <395520.patch.7d2e5370e2ab@nixpkgs.nixlore.dev>
In-Reply-To: <395520@nixpkgs.nixlore.dev>
References: <395520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395520/commits/7d2e5370e2ab87c51140216b55fada0ab76f48f5
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/eval.yml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
index 82781f96c736..93fab2f089c9 100644
--- a/.github/workflows/eval.yml
+++ b/.github/workflows/eval.yml
@@ -47,6 +47,9 @@ jobs:
         with:
           extra_nix_config: sandbox = true
 
+      - name: Ensure flake outputs on all systems still evaluate
+        run: nix --experimental-features 'nix-command flakes' flake check --all-systems --no-build
+
       - name: Evaluate the list of all attributes and get the systems matrix
         id: systems
         run: |
