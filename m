From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xppen_{3,4}: init at {3.4.9-240607,4.0.7-250117}; nixos/xppen: init
Date: Sun, 17 Nov 2024 09:56:17 +0000
Message-ID: <351647.c2481096844@nixpkgs.nixlore.dev>
In-Reply-To: <351647@nixpkgs.nixlore.dev>
References: <351647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351647#issuecomment-2481096844
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar Thanks for sharing, I believe changing these will work for you:

```diff
diff --git a/flake.nix b/flake.nix
index 9874cd2..cada9f1 100755
--- a/flake.nix
+++ b/flake.nix
@@ -27,7 +27,7 @@
 
 	inputs = {
 		# Official NixOS Package Source
-		nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
+		nixpkgs.url = "github:nixos/nixpkgs?ref=62fa59a63947";
 
 		# NixOS Package Source with XP Pen Drivers / app
 		xppen-pr.url = "github:gepbird/nixpkgs/xppen-init-v3-v4-nixos-module";
@@ -104,6 +104,7 @@
 				specialArgs = {
 					# Pass config variables from above
 					inherit userSettings;
+					inherit inputs;
 				};
 			};
 ```

I could reproduce the infinite recursion error, but I'm not sure why it wasn't something like "Function called without required argument 'inputs'". Passing `inputs` through `specialArgs` fixes that. But then I'm running into another issue where it tries to use apple-sdk on linux, but its related to bumping your system from an older nixpkgs to a newer one, locking nixpkgs to an older rev (eg. base of this PR) works. I'll let you figure that out but feel free to ping me if you're really stuck.
