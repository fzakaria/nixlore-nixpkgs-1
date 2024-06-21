From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nexusmods-app: use `enableUnfree` in name + description
Date: Fri, 21 Jun 2024 22:08:47 +0000
Message-ID: <321405.rc1649466185@nixpkgs.nixlore.dev>
In-Reply-To: <321405.rc1649459963@nixpkgs.nixlore.dev>
References: <321405@nixpkgs.nixlore.dev> <321405.rc1649459963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321405#discussion_r1649466185
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/check-nix-format.yml b/.github/workflows/check-nix-format.yml
> @@ -32,6 +32,8 @@ jobs:
>          # Each environment variable beginning with NIX_FMT_PATHS_ is a list of
>          # paths to check with nixfmt.
>          env:
> +          NIX_FMT_PATHS_BY_NAME: |
> +            pkgs/by-name/ne/nexusmods-app

It'll reduce future diff sizes if other by-name packages are added, consider these diffs:

```diff
@@ -32,7 +32,9 @@ jobs:
         # Each environment variable beginning with NIX_FMT_PATHS_ is a list of
         # paths to check with nixfmt.
         env:
-          NIX_FMT_PATHS_BY_NAME: pkgs/by-name/ne/nexusmods-app
+          NIX_FMT_PATHS_BY_NAME: |
+            pkgs/by-name/ne/nexusmods-app
+            pkgs/by-name/so/some-other
           NIX_FMT_PATHS_BSD: pkgs/os-specific/bsd
           NIX_FMT_PATHS_MPVSCRIPTS: pkgs/applications/video/mpv/scripts
           # Format paths related to the Nixpkgs CUDA ecosystem.
```
vs
```diff
--- a/.github/workflows/check-nix-format.yml
+++ b/.github/workflows/check-nix-format.yml
@@ -34,6 +34,7 @@ jobs:
         env:
           NIX_FMT_PATHS_BY_NAME: |
             pkgs/by-name/ne/nexusmods-app
+            pkgs/by-name/so/some-other
           NIX_FMT_PATHS_BSD: pkgs/os-specific/bsd
           NIX_FMT_PATHS_MPVSCRIPTS: pkgs/applications/video/mpv/scripts
           # Format paths related to the Nixpkgs CUDA ecosystem.
```
