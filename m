From: "OleMussmann" <OleMussmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nps: init at 0.2.9
Date: Sun, 02 Feb 2025 10:07:04 +0000
Message-ID: <376969.rc1938452586@nixpkgs.nixlore.dev>
In-Reply-To: <376969.rc1938338071@nixpkgs.nixlore.dev>
References: <376969@nixpkgs.nixlore.dev> <376969.rc1938338071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376969#discussion_r1938452586
X-GitHub-Login: OleMussmann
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

The platforms I can run CI tests on are `darwin` and `linux` from GitHub Actions. I would expect `nps` to run on `unix` platforms in general - probably even `all` - but since I don't want to [abuse Hydra as a testing platform](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#staging), I went conservative here.

I'm open for suggestions on how to approach this.
