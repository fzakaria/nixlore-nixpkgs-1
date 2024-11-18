From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] lib/systems: use `execline` from a bootstrap package set
Date: Mon, 18 Nov 2024 14:51:21 +0000
Message-ID: <356979.patch.572788555297@nixpkgs.nixlore.dev>
In-Reply-To: <356979@nixpkgs.nixlore.dev>
References: <356979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356979/commits/572788555297d4477a3fb4baaed0bd8210fed41a
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This avoids bringing in a bunch of cURL and OpenSSL stuff.
---
 lib/systems/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index a6ceef2cc3a1..41a761204534 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -283,7 +283,10 @@ let
           # to an emulator program. That is, if an emulator requires additional
           # arguments, a wrapper should be used.
           if pkgs.stdenv.hostPlatform.canExecute final
-          then "${pkgs.execline}/bin/exec"
+          # We use a bootstrap package set here to avoid bringing in
+          # an entire cURL/OpenSSL/etc. set to download the execline
+          # source code.
+          then "${pkgs.stdenv.__bootPackages.stdenv.__bootPackages.execline}/bin/exec"
           else if final.isWindows
           then "${wine}/bin/wine${optionalString (final.parsed.cpu.bits == 64) "64"}"
           else if final.isLinux && pkgs.stdenv.hostPlatform.isLinux && final.qemuArch != null
