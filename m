From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] antora-lunr-extension: init at 1.0.0-alpha.8
Date: Sun, 04 Aug 2024 22:27:09 +0000
Message-ID: <332341.rc1703406943@nixpkgs.nixlore.dev>
In-Reply-To: <332341.patch.6248c46b275c@nixpkgs.nixlore.dev>
References: <332341@nixpkgs.nixlore.dev> <332341.patch.6248c46b275c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332341#discussion_r1703406943
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antora-lunr-extension/package.nix b/pkgs/by-name/an/antora-lunr-extension/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +        -name "*.yml" \
> +        -exec \
> +          ${path.yq} \
> +          --in-place \
> +          --yaml-output \
> +          '.ui.bundle.url = "${uiBundle}"' \
> +          {} +
> +    '';

Should we make the tests pass or disable them similar to how `pkgs.antora` does it:

https://github.com/NixOS/nixpkgs/blob/bbb9e8d185d950d1b2faecbfe0c179916c3ad13c/pkgs/development/tools/documentation/antora/default.nix#L16-L20
