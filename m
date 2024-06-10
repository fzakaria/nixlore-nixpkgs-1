From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging-next] electron: fix build
Date: Mon, 10 Jun 2024 21:27:45 +0000
Message-ID: <318857.r2108781675@nixpkgs.nixlore.dev>
In-Reply-To: <318857@nixpkgs.nixlore.dev>
References: <318857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318857#pullrequestreview-2108781675
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there is a stray `pkgsBuildTarget` in `chromium/default.nix` now:

```diff
diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
index 317cb7de1011..9ce37e18fa86 100644
--- a/pkgs/applications/networking/browsers/chromium/default.nix
+++ b/pkgs/applications/networking/browsers/chromium/default.nix
@@ -18,7 +18,6 @@
 , cupsSupport ? true
 , pulseSupport ? config.pulseaudio or stdenv.isLinux
 , commandLineArgs ? ""
-, pkgsBuildTarget
 , pkgsBuildBuild
 , pkgs
 }:
```

But besides that, I don't feel confident reviewing this.

The code in question is mostly cross-compilation stuff that Amjoseph did before I joined `chromium.meta.maintainers` and I barely know anything about cross-compilation.

In case it helps other reviewers, the commits that introduced `pkgsBuildTarget` and `llvmPackages_attrName` were part of #229265, specifically c25897c1f327ebba6f73ef7ed6b9b6c93a2f3101 5f3c644b1ad7b73de1888177cea86b44513fb670.

Taking `llvm*` from `rustc` makes sense to me though, for what it's worth.

Thanks :)
