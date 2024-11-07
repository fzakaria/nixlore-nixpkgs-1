From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jujutsu: mark as vulnerable
Date: Thu, 07 Nov 2024 05:13:14 +0000
Message-ID: <354140.patch.8a0904e26647@nixpkgs.nixlore.dev>
In-Reply-To: <354140@nixpkgs.nixlore.dev>
References: <354140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354140/commits/8a0904e266470b6ce445f8b705a7df77076cd74d
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does not seem viable to backport the fix across half a year’s
internal changes. Jujutsu users are unlikely to be using a version
this old, anyway, given the current rapid pace of development.
---
 pkgs/applications/version-management/jujutsu/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/version-management/jujutsu/default.nix b/pkgs/applications/version-management/jujutsu/default.nix
index 54a7617f2b0f..bfd29157b49c 100644
--- a/pkgs/applications/version-management/jujutsu/default.nix
+++ b/pkgs/applications/version-management/jujutsu/default.nix
@@ -84,5 +84,6 @@ rustPlatform.buildRustPackage rec {
     license = licenses.asl20;
     maintainers = with maintainers; [ _0x4A6F thoughtpolice ];
     mainProgram = "jj";
+    knownVulnerabilities = [ "CVE-2024-51990" ];
   };
 }
