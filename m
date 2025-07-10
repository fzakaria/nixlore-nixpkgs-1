From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cup-docker{,-noserver}: init at 3.4.0
Date: Thu, 10 Jul 2025 17:35:18 +0000
Message-ID: <412710.rc2198310316@nixpkgs.nixlore.dev>
In-Reply-To: <412710.rc2196283159@nixpkgs.nixlore.dev>
References: <412710@nixpkgs.nixlore.dev> <412710.rc2196283159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412710#discussion_r2198310316
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cup-docker/package.nix b/pkgs/by-name/cu/cup-docker/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +  version = "3.4.0";
> +  src = fetchFromGitHub {
> +    owner = "sergi0g";
> +    repo = "cup";
> +    tag = "v${version}";
> +    hash = "sha256-ciH3t2L2eJhk1+JXTqEJSuHve8OuVod7AuQ3iFWmKRE=";
> +  };
> +  web = stdenvNoCC.mkDerivation (finalAttrs: {

Thanks for shining some light on this, @kuflierl.
And yet, this is one of the reasons why you shouldn't yolo your own builder, at least not in nixpkgs.

You should have waited for a proper bun builder, e.g. #414837, to land and become available in nixpkgs instead of adding this FOD to nixpkgs.
It would have literally been better if you had generated your own `package-lock.json` and used `buildNpmPackage` for this, especially for this very simple `package.json`.

Even going the route with per-platform-hashes would have been better. If you don't have access to a darwin machine, that's fine, most maintainers don't. You could have simply skipped darwin support and called it a day.

This FOD is still a bad FOD which should not have been merged.

> I even grepped for similar patterns for bun in nixpkgs before merging this.

The existing bun FODs in nixpkgs are different and multistaged, as they should be.
