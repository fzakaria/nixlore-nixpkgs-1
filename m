From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] vboot_reference: 135.16209 -> 143.16463; refactor; build with flashrom; rename to vboot-utils
Date: Tue, 05 Aug 2025 12:01:26 +0000
Message-ID: <418036.rc2254135178@nixpkgs.nixlore.dev>
In-Reply-To: <418036.patch.e3115a58eefa@nixpkgs.nixlore.dev>
References: <418036@nixpkgs.nixlore.dev> <418036.patch.e3115a58eefa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418036#discussion_r2254135178
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vb/vboot-utils/package.nix b/pkgs/by-name/vb/vboot-utils/package.nix
> @@ -3,36 +3,62 @@
> [...]
> -
> -  pname = "vboot_reference";
> +  versionFormatted = lib.concatStringsSep "-" (lib.versions.splitVersion finalAttrs.version);
> +  rev = "refs/heads/release-R${finalAttrs.versionFormatted}.B";
>  
>    src = fetchFromGitiles {
> +    inherit (finalAttrs) rev;
>      url = "https://chromium.googlesource.com/chromiumos/platform/vboot_reference";

```suggestion
    url = "https://chromium.googlesource.com/chromiumos/platform/vboot_reference";
    rev = "refs/heads/release-R${finalAttrs.versionFormatted}.B";
```
This should be accesible via src.rev
