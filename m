From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] isabelle: 2024 -> 2025
Date: Wed, 28 May 2025 17:28:43 +0000
Message-ID: <389562.rc2112413604@nixpkgs.nixlore.dev>
In-Reply-To: <389562.rc2112338674@nixpkgs.nixlore.dev>
References: <389562@nixpkgs.nixlore.dev> <389562.rc2112338674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389562#discussion_r2112413604
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18364,19 +18364,13 @@ with pkgs;
>    isabelle = callPackage ../by-name/is/isabelle/package.nix {
>      polyml = polyml.overrideAttrs {
>        pname = "polyml-for-isabelle";
> -      version = "2024";
> +      version = "2025";

Ok, it seems that it is an intentional `version` override then, despite not changing the `src`.
#411760 will add the following:

```diff
       version = "2025";
+      __intentionallyOverridingVersion = true; # avoid a warning, no src override
```

No action is required on your end.
If you were to remove `version` or add `src`, you can remove the extra line.

Sorry to bother you with this. CI requires that we keep the package set free of warnings, and that's probably for the better.
