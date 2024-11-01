From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] splice.nix: make `pkgs` `splicedPackages`
Date: Fri, 01 Nov 2024 15:24:07 +0000
Message-ID: <349316.c2452064154@nixpkgs.nixlore.dev>
In-Reply-To: <349316@nixpkgs.nixlore.dev>
References: <349316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349316#issuecomment-2452064154
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Interesting, the fetchpatch changes in https://github.com/NixOS/nixpkgs/commit/8614381eeaca089e3244cdc99c22518daadbba49 cause infinite recursion https://gist.github.com/GrahamcOfBorg/784e668fe0b8a16a5bf11b5b622654cc~~

Because `pkgs` isn't `__splicedPackages` in `all-packages.nix`

```
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a14ffa88fd95..a0e8dead9df9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11,6 +11,7 @@ res: pkgs: super:
 with pkgs;
 
 {
+  pkgs1 = pkgs;
   # A module system style type tag
   #
   # Allows the nixpkgs fixpoint, usually known as `pkgs` to be distinguished
```
```
nix-repl> pkgsStatic.pkgs1.bash ? __spliced
false
```
