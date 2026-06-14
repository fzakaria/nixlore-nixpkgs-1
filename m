From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/synapse: implement more advanced integration test
Date: Sun, 14 Jun 2026 23:07:47 +0000
Message-ID: <400845.rc3410405760@nixpkgs.nixlore.dev>
In-Reply-To: <400845.patch.923421ea3f8f@nixpkgs.nixlore.dev>
References: <400845@nixpkgs.nixlore.dev> <400845.patch.923421ea3f8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400845#discussion_r3410405760
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/matrix/synapse.nix b/nixos/tests/matrix/synapse.nix
> @@ -1,101 +1,211 @@
> [...]
> +        }
> +
> +        hints['hs1.test'] = '${nodes.synapse-with-workers.networking.primaryIPAddress}'
> +        hints['hs2.test'] = '${nodes.synapse-minimal.networking.primaryIPAddress}'
> +        hints['${mailerDomain}'] = '${nodes.mailserver.networking.primaryIPAddress}'
> +      '';
> +    };
> +  };

`nixos/lib/testing/network.nix`[^1] can do that for you out of the box as long as you set `networking.domain` and `networking.hostName`:
```diff
diff --git a/nixos/tests/matrix/synapse.nix b/nixos/tests/matrix/synapse.nix
index e0f48f15b172..034726da2e33 100644
--- a/nixos/tests/matrix/synapse.nix
+++ b/nixos/tests/matrix/synapse.nix
@@ -10,25 +10,6 @@ let
   bobName = "bob";
   bobPassword = "hunter2";
 
-  mkKresdConfig = nodes: {
-    services.kresd = {
-      enable = true;
-      extraConfig = ''
-        policy.add(policy.suffix(policy.PASS, policy.todnames({
-          'test',
-        })))
-
-        modules = {
-          'hints < iterate'
-        }
-
-        hints['hs1.test'] = '${nodes.synapse-with-workers.networking.primaryIPAddress}'
-        hints['hs2.test'] = '${nodes.synapse-minimal.networking.primaryIPAddress}'
-        hints['${mailerDomain}'] = '${nodes.mailserver.networking.primaryIPAddress}'
-      '';
-    };
-  };
-
   mkBundle =
     domain:
     pkgs.runCommand "bundle-${domain}"
@@ -53,12 +34,14 @@ let
     let
       bundle = mkBundle domain;
     in
-    {
+    { lib, ... }: {
       security.pki.certificateFiles = [
         mailerCerts.ca.cert
       ];
 
       networking = {
+        hostName = lib.head (lib.strings.splitString "." domain);
+        domain = lib.last (lib.strings.splitString "." domain);
         firewall.allowedTCPPorts = [
           80
           443
@@ -166,7 +149,6 @@ in
       {
         imports = [
           (mkHomeserverBase "hs1.test" nodes)
-          (mkKresdConfig nodes)
         ];
 
         services.matrix-synapse = lib.mkMerge [
@@ -262,12 +244,16 @@ in
           ];
       };
 
-    mailserver = {
+    mailserver = { lib, ... }: {
       security.pki.certificateFiles = [
         mailerCerts.ca.cert
       ];
 
-      networking.firewall.enable = false;
+      networking = {
+        hostName = lib.head (lib.strings.splitString "." mailerDomain);
+        domain = lib.last (lib.strings.splitString "." mailerDomain);
+        firewall.enable = false;
+      };
 
       services.postfix = {
         enable = true;
@@ -307,7 +293,6 @@ in
       {
         imports = [
           (mkHomeserverBase "hs2.test" nodes)
-          (mkKresdConfig nodes)
         ];
 
         services.matrix-synapse = lib.mkMerge [
@@ -324,10 +309,6 @@ in
     client =
       { pkgs, nodes, ... }:
       {
-        imports = [
-          (mkKresdConfig nodes)
-        ];
-
         environment.systemPackages = [
           # `pkgs.olm` is cached on c.n.o, even if this test isn't built due
           # to it being allow-listed in `pkgs/top-level/release.nix`.

```
Feel free to modify as you see fit.

 [^1]: https://github.com/NixOS/nixpkgs/blob/d716148924458d2ebf9b6b0443295649f2696f16/nixos/lib/testing/network.nix#L67-L70
