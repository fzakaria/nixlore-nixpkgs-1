From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proselint: migrate to by-name, modernize, adopt
Date: Sat, 15 Feb 2025 00:49:16 +0000
Message-ID: <382117.rc1956958555@nixpkgs.nixlore.dev>
In-Reply-To: <382117.patch.45546084f346@nixpkgs.nixlore.dev>
References: <382117@nixpkgs.nixlore.dev> <382117.patch.45546084f346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382117#discussion_r1956958555
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proselint/package.nix b/pkgs/by-name/pr/proselint/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Linter for prose";
> +    mainProgram = "proselint";
> +    homepage = "https://github.com/amperser/proselint";
> +    changelog = "https://github.com/amperser/proselint/blob/main/CHANGELOG.md#proselint${
> +      lib.replaceStrings [ "." ] [ "" ] version
> +    }";

```suggestion
    changelog = "https://github.com/amperser/proselint/releases/tag/${version}/CHANGELOG.md"
```
