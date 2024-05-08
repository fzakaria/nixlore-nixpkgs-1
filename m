From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] astro-language-server: init at 2.10.0
Date: Wed, 08 May 2024 12:48:07 +0000
Message-ID: <309100.rc1593975601@nixpkgs.nixlore.dev>
In-Reply-To: <309100.patch.21c7157f9092@nixpkgs.nixlore.dev>
References: <309100@nixpkgs.nixlore.dev> <309100.patch.21c7157f9092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309100#discussion_r1593975601
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/astro-language-server/package.nix b/pkgs/by-name/as/astro-language-server/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +    repo = "language-tools";
> +    rev = "@astrojs/language-server@${finalAttrs.version}";
> +    hash = "sha256-OfPe2bGcYWXZHkFc0iCiU3dPxbSsxX+ZVN6Fd7bMf9o=";
> +  };
> +
> +  sourceRoot = "${finalAttrs.src.name}/packages/language-server";
> +
> +  pnpm-deps = stdenvNoCC.mkDerivation {

Could we use instead:

```suggestion
  pnpmDeps = stdenvNoCC.mkDerivation {
```

Like the attribute usually used with `fetchPnpmDeps` in https://github.com/NixOS/nixpkgs/pull/290715 .
