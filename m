From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] multiout: add outputInclude
Date: Sun, 21 Jul 2024 11:30:15 +0000
Message-ID: <328888.patch.5a5ff50615bf@nixpkgs.nixlore.dev>
In-Reply-To: <328888@nixpkgs.nixlore.dev>
References: <328888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328888/commits/5a5ff50615bf6705c8da02f1d1eba9de18a2a8a9
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So that headers can be deployed separately from propagatedBuild{Inputs,Outputs}
---
 pkgs/build-support/setup-hooks/multiple-outputs.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/setup-hooks/multiple-outputs.sh b/pkgs/build-support/setup-hooks/multiple-outputs.sh
index 45096d833b42..ee2a74596921 100644
--- a/pkgs/build-support/setup-hooks/multiple-outputs.sh
+++ b/pkgs/build-support/setup-hooks/multiple-outputs.sh
@@ -49,7 +49,7 @@ _overrideFirst() {
 _overrideFirst outputDev "dev" "out"
 _overrideFirst outputBin "bin" "out"
 
-_overrideFirst outputInclude "$outputDev"
+_overrideFirst outputInclude "include" "$outputDev"
 
 # so-libs are often among the main things to keep, and so go to $out
 _overrideFirst outputLib "lib" "out"
