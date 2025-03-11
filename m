From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] podman-desktop: disable auto-signing (on darwin)
Date: Tue, 11 Mar 2025 02:34:08 +0000
Message-ID: <388871.patch.9fdd3b566069@nixpkgs.nixlore.dev>
In-Reply-To: <388871@nixpkgs.nixlore.dev>
References: <388871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388871/commits/9fdd3b56606926479f91f590c8ccda6234e1a266
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this variable set, builder will attempt to call to
/usr/bin/security - and fail on some restricted systems.

Signed-off-by: Ihar Hrachyshka <ihar.hrachyshka@gmail.com>
---
 pkgs/by-name/po/podman-desktop/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/po/podman-desktop/package.nix b/pkgs/by-name/po/podman-desktop/package.nix
index 6a8d20d75d76..4a0d3043bed3 100644
--- a/pkgs/by-name/po/podman-desktop/package.nix
+++ b/pkgs/by-name/po/podman-desktop/package.nix
@@ -39,6 +39,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
 
+  # Don't attempt to sign the darwin app bundle.
+  # It's impure and may fail in some restricted environments.
+  CSC_IDENTITY_AUTO_DISCOVERY = lib.optionals stdenv.hostPlatform.isDarwin "false";
+
   nativeBuildInputs = [
     nodejs
     pnpm_9.configHook
