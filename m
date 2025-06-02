From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lttng-ust: 2.13.8 -> 2.13.9, modernize
Date: Mon, 02 Jun 2025 21:42:13 +0000
Message-ID: <413294.r2889889847@nixpkgs.nixlore.dev>
In-Reply-To: <413294@nixpkgs.nixlore.dev>
References: <413294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413294#pullrequestreview-2889889847
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Good changes! Indeed this fixes armv7 build, nice work!

If you really want to, you could add update script and package config tester. Those are *nits*, imo they are not required for this update to be in a good spot. I might go back and add them myself. If there is no documentation about how to do something, then chances are whatever you do is fine, if not obviously outrageous. People nit-picking whitespace changes is just bad style, and unnecessarily frustrating for new-ish contributors that don't yet know which feedback to ignore...

One thing that i would appreciate: There seems to no longer be a need to keep the `hardeningDisable`, so that one should probably be dropped. Everything else is looking quite good!
```diff
diff --git a/pkgs/by-name/lt/lttng-ust/package.nix b/pkgs/by-name/lt/lttng-ust/package.nix
index 25f53a18584c..cf09a229a9fb 100644
--- a/pkgs/by-name/lt/lttng-ust/package.nix
+++ b/pkgs/by-name/lt/lttng-ust/package.nix
@@ -46,8 +46,6 @@ stdenv.mkDerivation (finalAttrs: {
     patchShebangs .
   '';
 
-  hardeningDisable = [ "trivialautovarinit" ];
-
   configureFlags = [ "--disable-examples" ];
 
   propagatedBuildInputs = [ liburcu ];
```

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
