From: "vinnymeller" <vinnymeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli: init at 0.1.5
Date: Thu, 26 Jun 2025 05:19:52 +0000
Message-ID: <419945.rc2168133097@nixpkgs.nixlore.dev>
In-Reply-To: <419945.patch.483bcbc861f0@nixpkgs.nixlore.dev>
References: <419945@nixpkgs.nixlore.dev> <419945.patch.483bcbc861f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419945#discussion_r2168133097
X-GitHub-Login: vinnymeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gemini-cli/package.nix b/pkgs/by-name/ge/gemini-cli/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    ln -sf "$out/lib/node_modules/@google/gemini-cli/bundle/gemini.js" "$out/bin/gemini"
> +
> +    patchShebangs "$out/bin" "$out/lib/node_modules/@google/gemini-cli/bundle/"
> +
> +    runHook postFixup
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };

IMO a custom update script should probably be used here -

attempting to update the package with the current update script "updates" to `version = "early-access"` (latest git tag) from 2 days ago, while on [npm](https://www.npmjs.com/package/@google/gemini-cli) it's up to 0.1.4

running e.g. the update script for `claude-code` works properly and updates to the latest npm version

doesn't seem, at this point, like google intends to keep tags/releases on github up to date

the update script from @omarjatoi's PR correctly updates this package to 0.1.4 

edit: to test with a given update script you can run `nix-shell maintainers/scripts/update.nix --argstr package gemini-cli` from the root of your local nixpkgs
