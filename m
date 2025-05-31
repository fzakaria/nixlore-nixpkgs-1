From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prettier: Migrate from nodePackages
Date: Sat, 31 May 2025 16:17:30 +0000
Message-ID: <412589.rc2118029905@nixpkgs.nixlore.dev>
In-Reply-To: <412589.patch.0e0ac8143c0a@nixpkgs.nixlore.dev>
References: <412589@nixpkgs.nixlore.dev> <412589.patch.0e0ac8143c0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412589#discussion_r2118029905
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prettier/package.nix b/pkgs/by-name/pr/prettier/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +  doInstallCheck = true;
> +
> +  passthru.updateScript = ./update.sh;
> +
> +  meta = {
> +    changelog = "https://github.com/prettier/prettier/blob/${finalAttrs.version}/CHANGELOG.md#${
> +      lib.strings.replaceString "." "" finalAttrs.version
> +    }";

The `#` anchor seems unnecessary, since the version it would refer to should always be at the top of the changelog.
