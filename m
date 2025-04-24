From: "Ryan Hendrickson" <ryan.hendrickson@alum.mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/hardened: disable io_uring
Date: Thu, 24 Apr 2025 21:05:27 +0000
Message-ID: <401557.patch.2a9f1bf0be36@nixpkgs.nixlore.dev>
In-Reply-To: <401557@nixpkgs.nixlore.dev>
References: <401557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401557/commits/2a9f1bf0be369bf103b781e73e4c23110e2c6346
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Google disables it in production[^1] due to being a major source of
vulnerabilities; maybe we should too.

[^1]: https://www.phoronix.com/news/Google-Restricting-IO_uring
---
 nixos/modules/profiles/hardened.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/profiles/hardened.nix b/nixos/modules/profiles/hardened.nix
index dc3bf597cd4b..ae0b5d348279 100644
--- a/nixos/modules/profiles/hardened.nix
+++ b/nixos/modules/profiles/hardened.nix
@@ -110,6 +110,10 @@ in
     # Disable ftrace debugging
     boot.kernel.sysctl."kernel.ftrace_enabled" = mkDefault false;
 
+    # Disable io_uring, a large source of security vulnerabilities
+    # https://security.googleblog.com/2023/06/learnings-from-kctf-vrps-42-linux.html
+    boot.kernel.sysctl."kernel.io_uring_disabled" = mkDefault 2;
+
     # Enable strict reverse path filtering (that is, do not attempt to route
     # packets that "obviously" do not belong to the iface's network; dropped
     # packets are logged as martians).
