From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] gn: modernize; add marcin-serwin and emilylange to maintainers; 0-unstable-2025-04-28 -> 0-unstable-2025-06-19
Date: Fri, 08 Aug 2025 20:39:36 +0000
Message-ID: <419337.rc2263952115@nixpkgs.nixlore.dev>
In-Reply-To: <419337.patch.28cefc6266c4@nixpkgs.nixlore.dev>
References: <419337@nixpkgs.nixlore.dev> <419337.patch.28cefc6266c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419337#discussion_r2263952115
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gn/package.nix b/pkgs/by-name/gn/gn/package.nix
> @@ -3,38 +3,30 @@
> [...]
>    src = fetchgit {
>      # Note: The TAR-Archives (+archive/${rev}.tar.gz) are not deterministic!
>      url = "https://gn.googlesource.com/gn";
> -    inherit rev sha256;
> +    # Note: Please use the recommended version for Chromium stable, i.e. from
> +    # <nixpkgs>/pkgs/applications/networking/browsers/chromium/info.json
> +    rev = "85cc21e94af590a267c1c7a47020d9b420f8a033";
> +    hash = "sha256-nc0ls1xKYq80mwPeOQpUI62x7ClBhaXaDGazoXdKFbg=";

In fea4f105b25d5d6706f3313f4fd40f382ca9c096, the hash should be `sha256-SYpWYvGGNLMZPR1LdKKgubbv+4QcxRw8EYp7cNI5wQQ=`:
```diff
diff --git a/pkgs/by-name/gn/gn/package.nix b/pkgs/by-name/gn/gn/package.nix
index b548fcf0d285..54764e338e85 100644
--- a/pkgs/by-name/gn/gn/package.nix
+++ b/pkgs/by-name/gn/gn/package.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation {
     # Note: Please use the recommended version for Chromium stable, i.e. from
     # <nixpkgs>/pkgs/applications/networking/browsers/chromium/info.json
     rev = "85cc21e94af590a267c1c7a47020d9b420f8a033";
-    hash = "sha256-nc0ls1xKYq80mwPeOQpUI62x7ClBhaXaDGazoXdKFbg=";
+    hash = "sha256-SYpWYvGGNLMZPR1LdKKgubbv+4QcxRw8EYp7cNI5wQQ=";
     leaveDotGit = true;
     deepClone = true;
     postFetch = ''
```
