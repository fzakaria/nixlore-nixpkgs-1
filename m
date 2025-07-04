From: "ghuntley" <ghuntley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] amp-cli: rewrite using writeShellApplication
Date: Fri, 04 Jul 2025 08:41:41 +0000
Message-ID: <422339.rc2184750465@nixpkgs.nixlore.dev>
In-Reply-To: <422339.patch.0f6709ce2763@nixpkgs.nixlore.dev>
References: <422339@nixpkgs.nixlore.dev> <422339.patch.0f6709ce2763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422339#discussion_r2184750465
X-GitHub-Login: ghuntley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amp-cli/package.nix b/pkgs/by-name/am/amp-cli/package.nix
> @@ -1,80 +1,31 @@
> [...]
> -    package = finalAttrs.finalPackage;
> -    command = "HOME=$(mktemp -d) amp --version";
> +    package = (writeShellApplication {
> +      name = "amp-cli";
> +      runtimeInputs = [ nodejs_22 ];
> +      text = ''exec npx --yes @sourcegraph/amp "$@"'';
> +    });
> +    command = "HOME=$(mktemp -d) amp-cli --version";

```suggestion
    command = "HOME=$(mktemp -d) amp --version";
```
