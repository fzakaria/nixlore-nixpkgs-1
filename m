From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tailscale: skip one more flaky test
Date: Thu, 15 May 2025 15:12:16 +0000
Message-ID: <407380.patch.679fc06cb8aa@nixpkgs.nixlore.dev>
In-Reply-To: <407380@nixpkgs.nixlore.dev>
References: <407380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407380/commits/679fc06cb8aa46ed82f0e190c074f12a8116c86a
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tailscale/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ta/tailscale/package.nix b/pkgs/by-name/ta/tailscale/package.nix
index 03265b7bf6fc..7a38ca10f68a 100644
--- a/pkgs/by-name/ta/tailscale/package.nix
+++ b/pkgs/by-name/ta/tailscale/package.nix
@@ -137,6 +137,9 @@ buildGoModule {
 
           # flaky: https://github.com/tailscale/tailscale/issues/7030
           "TestConcurrent"
+
+          # flaky: https://github.com/tailscale/tailscale/issues/11762
+          "TestTwoDevicePing"
         ]
         ++ lib.optionals stdenv.hostPlatform.isDarwin [
           # syscall default route interface en0 differs from netstat
