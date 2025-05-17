From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README: Document security expectations for new packages
Date: Sat, 17 May 2025 10:26:40 +0000
Message-ID: <405187.rc2094086521@nixpkgs.nixlore.dev>
In-Reply-To: <405187.patch.6cd1df5e5979@nixpkgs.nixlore.dev>
References: <405187@nixpkgs.nixlore.dev> <405187.patch.6cd1df5e5979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405187#discussion_r2094086521
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -30,12 +30,32 @@ Before adding a new package, please consider the following questions:
> [...]
>  
> +Special care has to be taken with security-critical software components. Because entries in the Nix store are inert and do nothing by themselves, packages should be considered by their intended use, e.g. when used together with a NixOS module.
> +
> +* Any package that immediately would need to be tagged with `meta.knownVulnerabilities` is unlikely to be fit for nixpkgs.
> +* Any package depending on a known-vulnerable library should be considered carefully.
> +* Packages typically used with untrusted data should have a maintained and responsible upstream. For example:
> +  * Any package which does not follow upstream security policies should be considered vulnerable. In particular, packages that vendor or fork web engines like Blink, Gecko or Webkit need to keep up with the frequent updates of those projects.
> +  * Any security-critical fast-moving package such as Chrome or Firefox (forks) should have at least one active committer among the maintainers. This encures no critical fixes are delayed unnecessarily, endangering unsuspecting users.

```suggestion
  * Any security-critical fast-moving package such as Chrome or Firefox (or their forks) should have at least one active committer among the maintainers. This ensures no critical fixes are delayed unnecessarily, endangering unsuspecting users.
```
