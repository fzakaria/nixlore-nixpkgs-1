From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .github/workflows/no-channel.yml: fix re-runs failing incorrectly
Date: Sun, 29 Dec 2024 16:06:49 +0000
Message-ID: <369170.patch.f7a887fc4ab5@nixpkgs.nixlore.dev>
In-Reply-To: <369170@nixpkgs.nixlore.dev>
References: <369170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369170/commits/f7a887fc4ab5ff5d737314f248496c7ca4a66622
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/no-channel.yml | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/.github/workflows/no-channel.yml b/.github/workflows/no-channel.yml
index 90c38f22c007..1f13c4d7a6f3 100644
--- a/.github/workflows/no-channel.yml
+++ b/.github/workflows/no-channel.yml
@@ -16,7 +16,8 @@ jobs:
     name: "This PR is is targeting a channel branch"
     runs-on: ubuntu-latest
     steps:
-    - run: |
+    - if: ${{ startsWith(github.base_ref, 'nixos') || startsWith(github.base_ref, 'nixpkgs') }}
+      run: |
         cat <<EOF
         The nixos-* and nixpkgs-* branches are pushed to by the channel
         release script and should not be merged into directly.
