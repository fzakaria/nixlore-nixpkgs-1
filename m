From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nps: init at 0.2.9
Date: Sun, 02 Feb 2025 22:13:05 +0000
Message-ID: <376969.rc1938593090@nixpkgs.nixlore.dev>
In-Reply-To: <376969.rc1938338071@nixpkgs.nixlore.dev>
References: <376969@nixpkgs.nixlore.dev> <376969.rc1938338071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376969#discussion_r1938593090
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/np/nps/package.nix b/pkgs/by-name/np/nps/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +        exact     SEARCH_TERM (PACKAGE_NAME is exactly SEARCH_TERM)
> +    '';
> +    changelog = "https://github.com/OleMussmann/nps/releases/tag/v${version}";
> +    homepage = "https://github.com/OleMussmann/nps";
> +    license = lib.licenses.mit;
> +    mainProgram = "nps";
> +    maintainers = with lib.maintainers; [ olemussmann ];
> +    platforms = with lib.platforms; (darwin ++ linux);

`ripgrep` is a good example actually. The platform list (from search.nixos.org) is only incidental due to the way the search index is built. The package itself does not set `meta.platforms` at all. (Which should be fixed...)

Regarding Windows support, at the moment Nix only does cross-building to Windows. So the tests are irrelevant (since they can't be run for cross builds).
