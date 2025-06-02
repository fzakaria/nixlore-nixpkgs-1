From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gysmo: init at 0.2.0
Date: Mon, 02 Jun 2025 20:56:05 +0000
Message-ID: <404903.r2889913014@nixpkgs.nixlore.dev>
In-Reply-To: <404903@nixpkgs.nixlore.dev>
References: <404903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404903#pullrequestreview-2889913014
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Remove the link to project README in `longDescription`
```patch
diff --git a/pkgs/by-name/gy/gysmo/package.nix b/pkgs/by-name/gy/gysmo/package.nix
index 65172a9d2e6b..469e780aa6e7 100644
--- a/pkgs/by-name/gy/gysmo/package.nix
+++ b/pkgs/by-name/gy/gysmo/package.nix
@@ -20,12 +20,11 @@ buildGoModule (finalAttrs: {
   meta = {
     description = "Display system information with a focus on customization and aesthetics";
     longDescription = ''
-      Gysmo is a terminal application that lets you display system information in a visually appealing way.
-      Although, it is not limited to just system information, as it can also display any text you want.
-      It is designed to be highly customizable, allowing users to tailor the output to their preferences.
-
-      The following link contains all the documentation you need to get started:
-      https://github.com/grosheth/gysmo/blob/main/README.md
+      Gysmo is a terminal application that lets you display system
+      information in a visually appealing way. Although, it is not
+      limited to just system information, as it can also display any
+      text you want. It is designed to be highly customizable,
+      allowing users to tailor the output to their preferences.
     '';
     homepage = "https://github.com/grosheth/gysmo";
     changelog = "https://github.com/grosheth/gysmo/blob/v${finalAttrs.version}/CHANGELOG.md";
```

Otherwise: (from https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md)


> Is the package ready for general use? We don't want to include projects that are too immature or are going to be abandoned immediately. In case of doubt, check with upstream.
>
> How realistic is it that it will be used by other people? It's good that nixpkgs caters to various niches, but if it's a niche of 5 people it's probably too small. A good estimate is checking upstream issues and pull requests, or other software repositories. Library packages should have at least one dependent.

This project seems very immature currently, as in, you are the sole author and package maintainer of your own project. I think this project should develop more on its own and obtain a larger userbase before being reconsidered for inclusion into nixpkgs.

If this package will just be used by you and a few others, you can add it to your own personal Nix configuration via this derivation without having to include it in nixpkgs and there are many resources online you can look at for how to acomplish this. You can also add a `flake.nix` or similar to your project so it can be consumed by other Nix users without having to be in nixpkgs itself.

I can't approve this PR as it stands currently, even if the derivation may be correct. I hope this has been a learning experience for you regardless.
