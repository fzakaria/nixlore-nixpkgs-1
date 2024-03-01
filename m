From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factor-lang: Restructure package for easier extension
Date: Fri, 01 Mar 2024 22:33:13 +0000
Message-ID: <287852.rc1509639630@nixpkgs.nixlore.dev>
In-Reply-To: <287852.patch.ba8b6022112a@nixpkgs.nixlore.dev>
References: <287852@nixpkgs.nixlore.dev> <287852.patch.ba8b6022112a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287852#discussion_r1509639630
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/factor.section.md b/doc/languages-frameworks/factor.section.md
> @@ -0,0 +1,166 @@
> [...]
> +}:
> +
> +factor-lang-scope.buildFactorApplication (finalArgs: {
> +  pname = "foo";
> +  version = "1.0";
> +
> +  src = fetchurl {
> +    url = with finalArgs; "https://some-forge.org/${pname}-${version}.tar.gz"

```suggestion
  pname = "foo";
  version = "1.0";

  src = fetchurl {
    url = "https://some-forge.org/foo-${finalAttrs.version}.tar.gz"
```
