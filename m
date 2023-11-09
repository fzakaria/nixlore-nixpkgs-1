From: "Lucas Bergman" <lucas@bergmans.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/unifi: Add extraJvmOptions option
Date: Thu, 09 Nov 2023 21:19:20 +0000
Message-ID: <266528.patch.07828dc05bcc@nixpkgs.nixlore.dev>
In-Reply-To: <266528@nixpkgs.nixlore.dev>
References: <266528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266528/commits/07828dc05bcc0d49c1516978a6f4bfb93b4138ce
X-GitHub-Login: lucasbergman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can be useful for adding extra logging, tweaking garbage collector
parameters, and for using JMX to monitor the JVM.
---
 nixos/modules/services/networking/unifi.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/modules/services/networking/unifi.nix b/nixos/modules/services/networking/unifi.nix
index b2d41402173c..537a4db95ca7 100644
--- a/nixos/modules/services/networking/unifi.nix
+++ b/nixos/modules/services/networking/unifi.nix
@@ -12,6 +12,7 @@ let
     ]
     ++ (lib.optional (cfg.initialJavaHeapSize != null) "-Xms${(toString cfg.initialJavaHeapSize)}m")
     ++ (lib.optional (cfg.maximumJavaHeapSize != null) "-Xmx${(toString cfg.maximumJavaHeapSize)}m")
+    ++ cfg.extraJvmOptions
     ++ [ "-jar" "${stateDir}/lib/ace.jar" ]);
 in
 {
@@ -85,6 +86,15 @@ in
       '';
     };
 
+    services.unifi.extraJvmOptions = lib.mkOption {
+      type = with lib.types; listOf str;
+      default = [ ];
+      example = lib.literalExpression ''["-Xlog:gc"]'';
+      description = lib.mdDoc ''
+        Set extra options to pass to the JVM.
+      '';
+    };
+
   };
 
   config = lib.mkIf cfg.enable {
