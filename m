From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nitter: match about page's version string with upstream
Date: Sun, 29 Jun 2025 04:25:37 +0000
Message-ID: <420879.rc2173593183@nixpkgs.nixlore.dev>
In-Reply-To: <420879.patch.56629ead4ce9@nixpkgs.nixlore.dev>
References: <420879@nixpkgs.nixlore.dev> <420879.patch.56629ead4ce9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420879#discussion_r2173593183
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nitter/package.nix b/pkgs/by-name/ni/nitter/package.nix
> @@ -6,53 +6,52 @@
> [...]
> -        inherit (finalAttrs.src) rev;
> -        url = builtins.replaceStrings [ "archive" ".tar.gz" ] [ "commit" "" ] finalAttrs.src.url;
> -      })
> +buildNimPackage (finalAttrs: rec {
> +  date = "2025-05-01";
> +
> +  pname = "nitter";
> +  version = "0-unstable-${date}";

```suggestion
  pname = "nitter";
  version = "0-unstable-${finalAttrs.date}";
  date = "2025-05-01";
```
