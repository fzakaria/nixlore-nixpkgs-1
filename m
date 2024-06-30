From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Logseq won't install anymore with electron 28
Date: Sun, 30 Jun 2024 19:41:14 +0000
Message-ID: <321540.c2198661766@nixpkgs.nixlore.dev>
In-Reply-To: <321540@nixpkgs.nixlore.dev>
References: <321540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321540#issuecomment-2198661766
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also I found some other issues, you might consider applying the following patch:

```diff
diff --git a/flake.nix b/flake.nix
index 046b391..40bdafc 100644
--- a/flake.nix
+++ b/flake.nix
@@ -55,19 +55,14 @@
         inherit credentials;
         inherit nixvim;
         home-manager = inputs.home-manager;
-        lib = nixpkgs.lib;
       };
 
     in
     {
       # Razer Blade Advanced bought in 2022
       "relief-melone-rba" = 
-      let
-        system = "x86_64-linux";
-      in
       nixpkgs.lib.nixosSystem 
       {
-        inherit system;
         inherit specialArgs; 
 
         modules = base_modules ++ [
```
