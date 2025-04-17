From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tailscale: skip flaky test
Date: Thu, 17 Apr 2025 12:37:53 +0000
Message-ID: <399456.patch.3bcd8378f3a1@nixpkgs.nixlore.dev>
In-Reply-To: <399456@nixpkgs.nixlore.dev>
References: <399456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399456/commits/3bcd8378f3a1efacbda34d155a4e4b9922d2ce9a
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tailscale/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ta/tailscale/package.nix b/pkgs/by-name/ta/tailscale/package.nix
index 40d1d302c0dd..706e29f931fb 100644
--- a/pkgs/by-name/ta/tailscale/package.nix
+++ b/pkgs/by-name/ta/tailscale/package.nix
@@ -134,6 +134,9 @@ buildGoModule {
           # test for a dev util which helps to fork golang.org/x/crypto/acme
           # not necessary and fails to match
           "TestSyncedToUpstream" # tempfork/acme
+
+          # flaky: https://github.com/tailscale/tailscale/issues/7030
+          "TestConcurrent"
         ]
         ++ lib.optionals stdenv.hostPlatform.isDarwin [
           # syscall default route interface en0 differs from netstat
