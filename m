From: "SomeoneSerge" <else@someonex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rustPlatform.maturinBuildHook: do not reset existing buildPhase
Date: Wed, 16 Oct 2024 15:31:32 +0000
Message-ID: <349068.patch.c50c9dc8c968@nixpkgs.nixlore.dev>
In-Reply-To: <349068@nixpkgs.nixlore.dev>
References: <349068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349068/commits/c50c9dc8c968d89d29aafc203671c9cc03d7fe8e
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/hooks/maturin-build-hook.sh | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/hooks/maturin-build-hook.sh b/pkgs/build-support/rust/hooks/maturin-build-hook.sh
index 2eab2124e70b..f423d7fd2f33 100644
--- a/pkgs/build-support/rust/hooks/maturin-build-hook.sh
+++ b/pkgs/build-support/rust/hooks/maturin-build-hook.sh
@@ -37,4 +37,6 @@ maturinBuildHook() {
     echo "Finished maturinBuildHook"
 }
 
-buildPhase=maturinBuildHook
+if [ -z "${dontMaturinBuild-}" ] && [ -z "${buildPhase-}" ]; then
+    buildPhase=maturinBuildHook
+fi
