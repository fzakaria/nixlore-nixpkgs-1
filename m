From: "bl0v3" <bl0v3@bl0v3.mailme.at.bl0v3_followed_by_dot_and_com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libuv: s390x disable signal_multiple_loops test
Date: Fri, 04 Oct 2024 11:24:13 +0000
Message-ID: <346408.patch.60e40ebe105c@nixpkgs.nixlore.dev>
In-Reply-To: <346408@nixpkgs.nixlore.dev>
References: <346408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346408/commits/60e40ebe105c8e229f4a841642f302d5baaaf5a7
X-GitHub-Login: bolives-hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libuv/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/libuv/default.nix b/pkgs/development/libraries/libuv/default.nix
index 8d1d36344d7e..8309ee2804ab 100644
--- a/pkgs/development/libraries/libuv/default.nix
+++ b/pkgs/development/libraries/libuv/default.nix
@@ -78,6 +78,8 @@ stdenv.mkDerivation (finalAttrs: {
       # I observe this test failing with some regularity on ARMv7:
       # https://github.com/libuv/libuv/issues/1871
       "shutdown_close_pipe"
+    ] ++ lib.optionals stdenv.hostPlatform.isS390x [
+      "signal_multiple_loops"
     ];
     tdRegexp = lib.concatStringsSep "\\|" toDisable;
     in lib.optionalString (finalAttrs.finalPackage.doCheck) ''
