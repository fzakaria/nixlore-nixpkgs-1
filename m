From: "Philipp Bartsch" <phil@grmr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rpcbind: enable PIE hardening
Date: Wed, 28 May 2025 23:27:11 +0000
Message-ID: <411916.patch.a2ae710f93d4@nixpkgs.nixlore.dev>
In-Reply-To: <411916@nixpkgs.nixlore.dev>
References: <411916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411916/commits/a2ae710f93d4afe417b2ad12ca105cfdbeb5dc5b
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rp/rpcbind/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/rp/rpcbind/package.nix b/pkgs/by-name/rp/rpcbind/package.nix
index f1dadd3a7857..07f9f6b02a5f 100644
--- a/pkgs/by-name/rp/rpcbind/package.nix
+++ b/pkgs/by-name/rp/rpcbind/package.nix
@@ -29,6 +29,8 @@ stdenv.mkDerivation {
     libtirpc
   ] ++ lib.optional useSystemd systemd;
 
+  hardeningEnable = [ "pie" ];
+
   configureFlags = [
     "--with-systemdsystemunitdir=${
       if useSystemd then "${placeholder "out"}/etc/systemd/system" else "no"
