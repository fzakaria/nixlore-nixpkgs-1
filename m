From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nerdfonts: separate into individual font packages, 3.2.1 -> 3.3.0
Date: Sun, 10 Nov 2024 22:12:11 +0000
Message-ID: <354543.c2466956369@nixpkgs.nixlore.dev>
In-Reply-To: <354543@nixpkgs.nixlore.dev>
References: <354543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354543#issuecomment-2466956369
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK so I checked out locally the PR, and I have a few remarks. 1st of all:

```diff
diff --git c/pkgs/data/fonts/nerd-fonts/default.nix i/pkgs/data/fonts/nerd-fonts/default.nix
index da73109d15cd..058b52c83116 100644
--- c/pkgs/data/fonts/nerd-fonts/default.nix
+++ i/pkgs/data/fonts/nerd-fonts/default.nix
@@ -13,7 +13,7 @@ let
       originalName,
       declaresRFN,
       version,
-      longDescription,
+      description,
       license,
       url,
       sha256,
@@ -45,7 +45,7 @@ let
       };
 
       meta = {
-        inherit longDescription license;
+        inherit description license;
         homepage = "https://nerdfonts.com/";
         changelog = "https://github.com/ryanoasis/nerd-fonts/blob/v${releaseVersion}/changelog.md";
         platforms = lib.platforms.all;
diff --git c/pkgs/data/fonts/nerd-fonts/update.js i/pkgs/data/fonts/nerd-fonts/update.js
index a6de983ebb90..f9c8ba977a3d 100644
--- c/pkgs/data/fonts/nerd-fonts/update.js
+++ i/pkgs/data/fonts/nerd-fonts/update.js
@@ -53,7 +53,7 @@ if (releaseVersion === formerReleaseVersion) {
             originalName: font.unpatchedName,
             declaresRFN: font.RFN,
             version: convertVersion(font.version, releaseInfo.published_at.split("T")[0]),
-            longDescription: font.description,
+            description: font.description,
             license: font.licenseId,
             url: url,
             sha256: sha256,

```

And the 2nd comment is the following: I tried to run the `update.sh` script locally with the above change, and it simply didn't do anything! Any idea why is that? I'm not familiar with `qjs`...

My 3rd comment is related: Do we expect `nix-shell maintainers/scripts/update.nix --argstr path nerd-fonts` to work? Like how updating all of Gnome's packages should work this way? I think it should be documented in a comment what is supposed to work.

There is also the idea of generating Nix expressions that will be easily update-able by nix-update or nixpkgs-update on a per font basis. This can be achieved by writing the hashes into a nix file of each font, and write an update script that will parse upstream's `fonts.json` info of the specific font and treat that only when trying to update.

After I ran the `update.js` script by my self (without the wrapper `update.sh`). I didn't manage to find time yet to add the font family attribute to the json file, but I will put my efforts into this once I'd feel the rest of the automatic updates structure will stabilize.
