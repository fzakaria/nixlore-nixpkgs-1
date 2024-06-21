From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nexusmods-app: use `enableUnfree` in name + description
Date: Fri, 21 Jun 2024 03:33:18 +0000
Message-ID: <321405.c2181938696@nixpkgs.nixlore.dev>
In-Reply-To: <321405@nixpkgs.nixlore.dev>
References: <321405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321405#issuecomment-2181938696
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I considered adding the package to the [check-nixfmt workflow](https://github.com/NixOS/nixpkgs/blob/master/.github/workflows/check-nix-format.yml), however that'd mean we'd have to format deps.nix too.

Details
```diff
diff --git a/.github/workflows/check-nix-format.yml b/.github/workflows/check-nix-format.yml
index 131803213cb5..999955e352b9 100644
--- a/.github/workflows/check-nix-format.yml
+++ b/.github/workflows/check-nix-format.yml
@@ -32,6 +32,8 @@ jobs:
         # Each environment variable beginning with NIX_FMT_PATHS_ is a list of
         # paths to check with nixfmt.
         env:
+          NIX_FMT_PATHS_BY_NAME: |
+            pkgs/by-name/ne/nexusmods-app
           NIX_FMT_PATHS_BSD: pkgs/os-specific/bsd
           NIX_FMT_PATHS_MPVSCRIPTS: pkgs/applications/video/mpv/scripts
           # Format paths related to the Nixpkgs CUDA ecosystem.
```
