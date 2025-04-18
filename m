From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coreutils: skip ls with acl test
Date: Fri, 18 Apr 2025 13:46:41 +0000
Message-ID: <399751.patch.f7e896cdd472@nixpkgs.nixlore.dev>
In-Reply-To: <399751@nixpkgs.nixlore.dev>
References: <399751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399751/commits/f7e896cdd47210773fc2e3e8b8d638e50bb0a447
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/coreutils/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/misc/coreutils/default.nix b/pkgs/tools/misc/coreutils/default.nix
index f87f92363eee..6028fd85e42b 100644
--- a/pkgs/tools/misc/coreutils/default.nix
+++ b/pkgs/tools/misc/coreutils/default.nix
@@ -97,6 +97,9 @@ stdenv.mkDerivation rec {
 
       # intermittent failures on builders, unknown reason
       sed '2i echo Skipping du basic test && exit 77' -i ./tests/du/basic.sh
+
+      # fails when syscalls related to acl not being available, e.g. in sandboxed environment
+      sed '2i echo Skipping ls -al with acl test && exit 77' -i ./tests/ls/acl.sh
     ''
     + (optionalString (stdenv.hostPlatform.libc == "musl") (
       concatStringsSep "\n" [
