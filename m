From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_pop-wallpapers:_1.0.5_=E2=86=92_1.0.5-unstable-?= =?utf-8?q?2025-06-24?=
Date: Mon, 23 Jun 2025 02:59:43 +0000
Message-ID: <419142.c2994755471@nixpkgs.nixlore.dev>
In-Reply-To: <419142@nixpkgs.nixlore.dev>
References: <419142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419142#issuecomment-2994755471
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Use `placeholder` (got the idea from `pkgs/by-name/co/cosmic-wallpapers/package.nix` which has a similar builder.
- Rebased on current master.

```diff
diff --git a/pkgs/by-name/po/pop-wallpapers/package.nix b/pkgs/by-name/po/pop-wallpapers/package.nix
index 1d2dcefa7f78..e59afe9fdade 100644
--- a/pkgs/by-name/po/pop-wallpapers/package.nix
+++ b/pkgs/by-name/po/pop-wallpapers/package.nix
@@ -27,7 +27,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ imagemagick ];
 
-  makeFlags = [ "prefix=$(out)" ];
+  makeFlags = [ "prefix=${placeholder "out"}" ];
 
   passthru.updateScript = nix-update-script { };
 
```
