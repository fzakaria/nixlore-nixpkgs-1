From: "uonr" <dev@yuru.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] importNpmLock: handle "resolved" is null
Date: Wed, 30 Apr 2025 11:27:11 +0000
Message-ID: <403025.patch.339d1d1cb1f6@nixpkgs.nixlore.dev>
In-Reply-To: <403025@nixpkgs.nixlore.dev>
References: <403025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403025/commits/339d1d1cb1f669d534acdae9641185ea97b5970d
X-GitHub-Login: uonr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/node/import-npm-lock/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/node/import-npm-lock/default.nix b/pkgs/build-support/node/import-npm-lock/default.nix
index 7442d48bad16..d80643d60a32 100644
--- a/pkgs/build-support/node/import-npm-lock/default.nix
+++ b/pkgs/build-support/node/import-npm-lock/default.nix
@@ -27,7 +27,7 @@ let
       fetcherOpts,
     }:
     (
-      if module ? "resolved" then
+      if module ? "resolved" && module.resolved != null then
         (
           let
             # Parse scheme from URL
