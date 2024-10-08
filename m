From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] srcOnly: Fix bug introduced by rewrite
Date: Tue, 08 Oct 2024 17:16:30 +0000
Message-ID: <347316.patch.cbabc6874d1b@nixpkgs.nixlore.dev>
In-Reply-To: <347316@nixpkgs.nixlore.dev>
References: <347316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347316/commits/cbabc6874d1bfd0d8851318787771606e6cb271a
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/src-only/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/src-only/default.nix b/pkgs/build-support/src-only/default.nix
index 86fdda489077..d43bada43794 100644
--- a/pkgs/build-support/src-only/default.nix
+++ b/pkgs/build-support/src-only/default.nix
@@ -45,6 +45,8 @@ let
     // {
       name = "${name}-source";
 
+      outputs = [ "out" ];
+
       phases = [
         "unpackPhase"
         "patchPhase"
