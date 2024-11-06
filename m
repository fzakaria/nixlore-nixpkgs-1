From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] invoiceplane: Build from source
Date: Wed, 06 Nov 2024 00:06:15 +0000
Message-ID: <353783.rc1830230225@nixpkgs.nixlore.dev>
In-Reply-To: <353783.patch.19ce591f4e3c@nixpkgs.nixlore.dev>
References: <353783@nixpkgs.nixlore.dev> <353783.patch.19ce591f4e3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353783#discussion_r1830230225
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/invoiceplane/package.nix b/pkgs/by-name/in/invoiceplane/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +  # Upstream composer.json file is missing the name, description and license fields
> +  composerStrictValidation = false;
> +
> +  configurePhase = ''
> +    runHook preConfigure
> +
> +    export HOME=$(mktemp -d)
> +    yarn config --offline set yarn-offline-mirror $offlineCache

You might be mixing the old yarn tools with the new ones. I would try to closely follow https://github.com/NixOS/nixpkgs/blob/9c85f9aa686888ac591d98d136eef71c5253fa72/doc/languages-frameworks/javascript.section.md#yarn-javascript-yarn

Also I would look at hedgedoc which does it super hacky though
