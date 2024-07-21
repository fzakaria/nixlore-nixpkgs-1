From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] multiout: add outputStatic
Date: Sun, 21 Jul 2024 11:30:16 +0000
Message-ID: <328888.patch.bafc42f81cd7@nixpkgs.nixlore.dev>
In-Reply-To: <328888@nixpkgs.nixlore.dev>
References: <328888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328888/commits/bafc42f81cd7af70044bf28c05d668259d39ac77
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/setup-hooks/multiple-outputs.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/setup-hooks/multiple-outputs.sh b/pkgs/build-support/setup-hooks/multiple-outputs.sh
index ee2a74596921..13f8653a1879 100644
--- a/pkgs/build-support/setup-hooks/multiple-outputs.sh
+++ b/pkgs/build-support/setup-hooks/multiple-outputs.sh
@@ -53,6 +53,7 @@ _overrideFirst outputInclude "include" "$outputDev"
 
 # so-libs are often among the main things to keep, and so go to $out
 _overrideFirst outputLib "lib" "out"
+_overrideFirst outputStatic "static" "$outputLib"
 
 _overrideFirst outputDoc "doc" "out"
 _overrideFirst outputDevdoc "devdoc" REMOVE # documentation for developers
