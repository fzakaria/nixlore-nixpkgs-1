From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yt-dlp: use fetchFromGitHub, use `nix-update-script`, generate manpages with pandoc
Date: Fri, 11 Jul 2025 21:40:27 +0000
Message-ID: <421372.rc2201928332@nixpkgs.nixlore.dev>
In-Reply-To: <421372.patch.182bc1e5f931@nixpkgs.nixlore.dev>
References: <421372@nixpkgs.nixlore.dev> <421372.patch.182bc1e5f931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421372#discussion_r2201928332
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yt/yt-dlp/package.nix b/pkgs/by-name/yt/yt-dlp/package.nix
> @@ -68,25 +89,31 @@ python3Packages.buildPythonApplication rec {
> [...]
> +      installShellCompletion \
> +        --bash completions/bash/yt-dlp \
> +        --fish completions/fish/yt-dlp.fish \
> +        --zsh completions/zsh/_yt-dlp
>  
> -  meta = with lib; {
> -    homepage = "https://github.com/yt-dlp/yt-dlp/";
> +      install -Dm644 Changelog.md README.md -t "$out/share/doc/yt-dlp"

```suggestion
      install -Dm644 Changelog.md README.md -t "$out/share/doc/yt_dlp"
```

I diffed the build before and after

```diff
@@ -3390,8 +3389,9 @@
     │   └── completions
     │       └── yt-dlp
     ├── doc
-    │   └── yt_dlp
-    │       └── README.txt
+    │   └── yt-dlp
+    │       ├── Changelog.md
+    │       └── README.md
     ├── fish
     │   └── vendor_completions.d
     │       └── yt-dlp.fish
```
