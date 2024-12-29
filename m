From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stash: refactor; 0.25.1 -> 0.27.2; nixos/stash: init
Date: Sun, 29 Dec 2024 14:29:33 +0000
Message-ID: <323231.rc1899141877@nixpkgs.nixlore.dev>
In-Reply-To: <323231.rc1894640468@nixpkgs.nixlore.dev>
References: <323231@nixpkgs.nixlore.dev> <323231.rc1894640468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323231#discussion_r1899141877
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stash/package.nix b/pkgs/by-name/st/stash/package.nix
> @@ -1,50 +1,147 @@
> [...]
> +
> +    yarnOfflineCache = fetchYarnDeps {
> +      yarnLock = "${final.src}/yarn.lock";
> +      hash = yarnHash;
> +    };
> +
> +    nativeBuildInputs = [
> +      yarnConfigHook

I think this was also fixed for all yarnConfigHook uses meanwhile.
