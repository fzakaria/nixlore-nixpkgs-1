From: "camelpunch" <camelpunch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mix2nix: 0.1.8 -> 0.1.9
Date: Sat, 03 Feb 2024 10:27:26 +0000
Message-ID: <281029.c1925257935@nixpkgs.nixlore.dev>
In-Reply-To: <281029@nixpkgs.nixlore.dev>
References: <281029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281029#issuecomment-1925257935
X-GitHub-Login: camelpunch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ydlr looks like we need to resolve a minor conflict in `all-packages.nix`:
```
diff --cc pkgs/top-level/all-packages.nix
index e5e355660a49,0b3b10b6f58b..000000000000
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@@ -744,9 -750,12 +744,18 @@@ with pkgs
      inherit (darwin) DarwinTools;
    };
  
++<<<<<<< HEAD
 +  mix2nix = callPackage ../development/tools/mix2nix {
 +    elixir = elixir_1_14;
 +  };
++=======
+   rtthost = callPackage ../development/tools/rust/rtthost {
+     inherit (darwin.apple_sdk.frameworks) AppKit;
+     inherit (darwin) DarwinTools;
+   };
+ 
+   mix2nix = callPackage ../development/tools/mix2nix { };
++>>>>>>> ydlr/mix2nix_0.1.9
  
    n98-magerun = callPackage ../development/tools/misc/n98-magerun { };
```
Could potentially move to a [name-based directory package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md), and remove the entry from `all-packages.nix`. I did that for [another package](https://github.com/NixOS/nixpkgs/pull/278461/files).
