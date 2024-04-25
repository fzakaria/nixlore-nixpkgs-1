From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] missidentify: init at 1.0
Date: Thu, 25 Apr 2024 05:54:28 +0000
Message-ID: <289535.rc1578907427@nixpkgs.nixlore.dev>
In-Reply-To: <289535.patch.265c3d737ebb@nixpkgs.nixlore.dev>
References: <289535@nixpkgs.nixlore.dev> <289535.patch.265c3d737ebb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289535#discussion_r1578907427
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/missidentify/package.nix b/pkgs/by-name/mi/missidentify/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +      url = "https://salsa.debian.org/pkg-security-team/missidentify/-/raw/14b7169c3157dbad65fc80fdd82ec6634df20ffd/debian/patches/fix-FTBFS-Hurd.patch";
> +      hash = "sha256-yn3UMFTCGaOOJM4alxQVsFSgcs6P7ivD8/OAmCtj7Z8=";
> +    })
> +    # fix a hyphen used as minus sign and a typo in manpage.
> +    (fetchpatch {
> +      url = "https://salsa.debian.org/pkg-security-team/missidentify/-/raw/14b7169c3157dbad65fc80fdd82ec6634df20ffd/debian/patches/fix-manpage.patch";
> +      hash = "sha256-TwizpORqGqM8aPlotOFJ5cPAE6A9HywEVTBGRcKjxo4=";
> +    })

Add this patch to fix darwin builds
```diff
--- a/main.h
+++ b/main.h
@@ -68,7 +68,7 @@ memset(VAR,0,SIZE * sizeof(TYPE));
 
 
 
-#ifdef __GLIBC__
+#if defined(__GLIBC__) || defined (__APPLE__)
 extern char *__progname;
 #else
 char *__progname;

```
