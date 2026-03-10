From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zen-browser: init at 1.23.4b
Date: Tue, 10 Mar 2026 07:07:18 +0000
Message-ID: <363992.rc2909768092@nixpkgs.nixlore.dev>
In-Reply-To: <363992.rc2907408212@nixpkgs.nixlore.dev>
References: <363992@nixpkgs.nixlore.dev> <363992.rc2907408212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363992#discussion_r2909768092
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zen-browser/package.nix b/pkgs/by-name/ze/zen-browser/package.nix
> @@ -0,0 +1,160 @@
> [...]
> +    downloadPage = "https://zen-browser.app/download/";
> +    changelog = "https://zen-browser.app/release-notes/#${version}";
> +    maintainers = with lib.maintainers; [
> +      matthewpi
> +      titaniumtown
> +      eveeifyeve
> +    ];
> +    platforms = lib.platforms.linux ++ lib.platforms.darwin;

> Doing that would actually create a list with two nested lists, since `lib.platforms.linux` and `lib.platforms.darwin` are just lists of system strings. So `++` is the correct approach here.

I agree with this, marking this as resolved.

Please see https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#a-reviewer-requested-a-bunch-of-insubstantial-changes
