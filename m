From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonar-scanner-cli: 4.7.0.2747 -> 6.2.1.4610
Date: Thu, 22 Aug 2024 18:13:40 +0000
Message-ID: <329764.rc1727608786@nixpkgs.nixlore.dev>
In-Reply-To: <329764.rc1726944276@nixpkgs.nixlore.dev>
References: <329764@nixpkgs.nixlore.dev> <329764.rc1726944276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329764#discussion_r1727608786
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sonar-scanner-cli/package.nix b/pkgs/by-name/so/sonar-scanner-cli/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +    wrapProgram $out/bin/sonar-scanner \
> +      --prefix PATH : ${
> +        lib.makeBinPath [
> +          coreutils
> +          jre
> +          which
> +        ]
> +      } \

This was auto-done by `nixfmt` (uses the `nixfmt-rfc-style` variant required for packages in `pkgs/by-name`). The `nixfmt-check` PR check complains otherwise.

```shell
cd nixpkgs

# See nixpkgs/shell.nix.
nix-shell

# Format PR Nix files.
nixfmt pkgs/by-name/so/sonar-scanner-cli
```
