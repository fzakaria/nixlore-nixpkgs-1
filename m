From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zmk-studio: init at 0.3.1
Date: Sat, 09 Aug 2025 19:53:29 +0000
Message-ID: <400653.rc2264945193@nixpkgs.nixlore.dev>
In-Reply-To: <400653.patch.2ae7fb8d6961@nixpkgs.nixlore.dev>
References: <400653@nixpkgs.nixlore.dev> <400653.patch.2ae7fb8d6961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400653#discussion_r2264945193
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zm/zmk-studio/package.nix b/pkgs/by-name/zm/zmk-studio/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +    repo = "zmk-studio";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-g7JqALJLB9hT35ZLGKp7SAH+nj8BhJgTattEwSh8Ss8=";
> +  };
> +
> +  patches = [
> +    # generated using `npx npm-package-lock-add-resolved`
> +    ./add-missing-lockfile-integrity.patch

Instead of this, we can add a postFetch that uses [npm-lockfile-fix](https://search.nixos.org/packages?channel=25.05&show=npm-lockfile-fix&from=0&size=50&sort=relevance&type=packages&query=npm-lockfile-fix)

Here's an example: https://github.com/NixOS/nixpkgs/blob/nixos-25.05/pkgs/by-name/ma/mattermost/package.nix#L117C20-L117C36

Note that we also do other fixups because Mattermost's lockfile is extra broken, so you don't need those, but a single invocation of npm-lockfile-fix in a postFetch should remove the need for this patch. :-)
