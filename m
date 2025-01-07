From: "gale" <git@galewebsite.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slimevr-server: fix OSC support
Date: Tue, 07 Jan 2025 04:19:15 +0000
Message-ID: <371677.patch.14d97890361d@nixpkgs.nixlore.dev>
In-Reply-To: <371677@nixpkgs.nixlore.dev>
References: <371677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371677/commits/14d97890361d49ca4a9415788cabd98f86d3014b
X-GitHub-Login: gale-explores
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slimevr-server/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sl/slimevr-server/package.nix b/pkgs/by-name/sl/slimevr-server/package.nix
index 2cc03b62f794..18f855bd4811 100644
--- a/pkgs/by-name/sl/slimevr-server/package.nix
+++ b/pkgs/by-name/sl/slimevr-server/package.nix
@@ -4,13 +4,14 @@
   runCommand,
   replaceVars,
   slimevr,
-  jdk17_headless,
+  jdk17,
   gradle,
   hidapi,
   makeWrapper,
 }:
 let
-  java = jdk17_headless;
+  # JDK can't be headless while SlimeVR uses JavaOSC 0.8.
+  java = jdk17;
   # Without this the hidapi bundled with `org.hid4java:hid4java` will be used.
   # The bundled version won't be able to find `libudev.so.1`.
   javaOptions =
