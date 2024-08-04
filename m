From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] antora-lunr-extension: init at 1.0.0-alpha.8
Date: Sun, 04 Aug 2024 22:27:43 +0000
Message-ID: <332341.rc1703407090@nixpkgs.nixlore.dev>
In-Reply-To: <332341.patch.6248c46b275c@nixpkgs.nixlore.dev>
References: <332341@nixpkgs.nixlore.dev> <332341.patch.6248c46b275c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332341#discussion_r1703407090
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antora-lunr-extension/package.nix b/pkgs/by-name/an/antora-lunr-extension/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +
> +      # Override UI bundle URL with a Nix store path to prevent tests from
> +      # fetching the latest version.
> +      find \
> +        test \
> +        -type f \
> +        -name "*.yml" \
> +        -exec \

I assume
```bash
find test -type f -name "*.yml" -exec <COMMAND> {} +
```
should be preferred over
```bash
fd --extension yml . test --exec-batch <COMMAND>
```
to potentially reduce evaluation bandwidth, right?
