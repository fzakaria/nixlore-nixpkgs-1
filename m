From: "OleMussmann" <OleMussmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nps: init at 0.2.9
Date: Wed, 05 Feb 2025 13:18:04 +0000
Message-ID: <376969.rc1942931115@nixpkgs.nixlore.dev>
In-Reply-To: <376969.rc1938338071@nixpkgs.nixlore.dev>
References: <376969@nixpkgs.nixlore.dev> <376969.rc1938338071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376969#discussion_r1942931115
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

I finally managed to test things in a Windows VM with WSL. Everything runs fine, all tests pass.

After some digging I found quite some rust packages with `platforms = lib.platforms.all;`, among which there are some that use [termcolor](https://github.com/lockbook/lockbook/blob/00bb744c73ae6ae2ad36af7e34a2c4cb41158ee3/Cargo.lock#L1367), which was my reason for possibly excluding platforms.

So `nps` should run basically anywhere, I changed platforms to `all`.
