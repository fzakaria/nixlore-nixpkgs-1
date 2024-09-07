From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] lavalauncher: mark as broken for Darwin
Date: Sat, 07 Sep 2024 02:44:32 +0000
Message-ID: <340239.patch.edfe07384d68@nixpkgs.nixlore.dev>
In-Reply-To: <340239@nixpkgs.nixlore.dev>
References: <340239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340239/commits/edfe07384d687f33e8caf05c7c070331d4d2ac1a
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mostly to fulfill the formalities, since (IIRC) it is not expected to
run in Darwin.

```meson.build:52:23: ERROR: C shared or static library 'rt' not found```

https://logs.ofborg.org/?key=nixos/nixpkgs.340239&attempt_id=1f05cada-67d2-4cfe-b6a8-4bf4571b9375
---
 pkgs/by-name/la/lavalauncher/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/la/lavalauncher/package.nix b/pkgs/by-name/la/lavalauncher/package.nix
index e3c745f55740..a990d58eb4df 100644
--- a/pkgs/by-name/la/lavalauncher/package.nix
+++ b/pkgs/by-name/la/lavalauncher/package.nix
@@ -71,5 +71,8 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "lavalauncher";
     maintainers = with lib.maintainers; [ AndersonTorres ];
     inherit (wayland.meta) platforms;
+    # meson.build:52:23: ERROR: C shared or static library 'rt' not found
+    # https://logs.ofborg.org/?key=nixos/nixpkgs.340239&attempt_id=1f05cada-67d2-4cfe-b6a8-4bf4571b9375
+    broken = stdenv.hostPlatform.isDarwin;
   };
 })
