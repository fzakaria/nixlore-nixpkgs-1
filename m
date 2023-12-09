From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.scat: unbreak
Date: Sat, 09 Dec 2023 22:37:33 +0000
Message-ID: <273211.rc1421604239@nixpkgs.nixlore.dev>
In-Reply-To: <273211.patch.d3fcf59b678b@nixpkgs.nixlore.dev>
References: <273211@nixpkgs.nixlore.dev> <273211.patch.d3fcf59b678b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273211#discussion_r1421604239
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1314,12 +1314,19 @@ self: super: {
> [...]
> +      # Fix build with base >= 4.11
> +      (fetchpatch {
> +        url = "https://github.com/redelmann/scat/commit/429f22944b7634b8789cb3805292bcc2b23e3e9f.diff";
> +        hash = "sha256-FLr1KfBaSYzI6MiZIBY1CkgAb5sThvvgjrSAN8EV0h4=";
> +      })
> +      # Fix build with vector >= 0.13
> +      (fetchpatch {
> +        url = "https://github.com/redelmann/scat/pull/8.diff";

Prefer stable URLs:

```suggestion
        url = "https://github.com/redelmann/scat/commit/e21cc9c17b5b605b5bc0aacad66d44bbe0beb8c4.diff";
```
