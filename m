From: "fugidev" <fugidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joplin-desktop: build from source
Date: Mon, 30 Jun 2025 21:45:48 +0000
Message-ID: <417048.rc2176023705@nixpkgs.nixlore.dev>
In-Reply-To: <417048.rc2149132822@nixpkgs.nixlore.dev>
References: <417048@nixpkgs.nixlore.dev> <417048.rc2149132822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417048#discussion_r2176023705
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jo/joplin-desktop/package.nix b/pkgs/by-name/jo/joplin-desktop/package.nix
> @@ -1,26 +1,187 @@
> [...]
> +  pango,
> +  cairo,
> +  pixman,
> +  libsecret,
> +  electron,
> +  xcbuild,
> +  buildPackages,
> +  callPackage,

Another thought on this: packages that use `fetchYarnBerryDeps` apparently land on cache.nixos.org for Darwin just fine. So only building it locally, with sandbox enabled, won't work (only if the offlineCache would change even, otherwise e.g. overriding the package should be completely fine too). I think that doesn't actually need to be a blocker for replacing the binary package completely.

The other problem I mentioned is probably still relevant until the fix lands in master: https://nixpk.gs/pr-tracker.html?pr=416077
(Unless hydra builds darwin packages with sandbox disabled)
