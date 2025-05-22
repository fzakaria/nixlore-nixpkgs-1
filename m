From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] tailscale: disable timeout taildrop tests
Date: Thu, 22 May 2025 11:25:32 +0000
Message-ID: <409723.patch.4b78b9bee503@nixpkgs.nixlore.dev>
In-Reply-To: <409723@nixpkgs.nixlore.dev>
References: <409723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409723/commits/4b78b9bee5031af00396643018feb2d2b9045c31
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tailscale/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ta/tailscale/package.nix b/pkgs/by-name/ta/tailscale/package.nix
index fb6d96b8c303..93d1e218db91 100644
--- a/pkgs/by-name/ta/tailscale/package.nix
+++ b/pkgs/by-name/ta/tailscale/package.nix
@@ -141,6 +141,10 @@ buildGoModule {
 
           # flaky: https://github.com/tailscale/tailscale/issues/11762
           "TestTwoDevicePing"
+
+          # timeout 10m
+          "TestTaildropIntegration"
+          "TestTaildropIntegration_Fresh"
         ]
         ++ lib.optionals stdenv.hostPlatform.isDarwin [
           # syscall default route interface en0 differs from netstat
