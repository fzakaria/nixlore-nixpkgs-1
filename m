From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost: build webapp from source
Date: Sat, 04 Jan 2025 02:52:52 +0000
Message-ID: <370450.rc1902273211@nixpkgs.nixlore.dev>
In-Reply-To: <370450.rc1902115539@nixpkgs.nixlore.dev>
References: <370450@nixpkgs.nixlore.dev> <370450.rc1902115539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370450#discussion_r1902273211
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mattermost/package.nix b/pkgs/by-name/ma/mattermost/package.nix
> @@ -32,14 +34,54 @@ buildGoModule rec {
> [...]
> +  webapp = buildNpmPackage rec {
> +    pname = "mattermost-webapp";
> +    inherit version src;
> +
> +    sourceRoot = "${src.name}/webapp";
> +
> +    # Fix build dependency conflicts
> +    patchedPackageJSON = runCommand "package.json" { } ''

1. It looks like something about this method results in a non-reproducible output hash. Some debugging reveals it to be the `diff` call (which would mostly just be useful if we were upstreaming these patches, but it includes file date information in it that makes the hash nondeterministic, as it turns out). So remove the lines:

```
      # Produce a diff that's useful for upstreaming changes.
      ${diffutils}/bin/diff -u package-lock.json package-lock.fixed.json > package-lock.json.diff || true
```

The correct output hash now appears to be `sha256-G9RYktnnVXdhNWp8q+bNbdlHB9ZOGtnESnZVOA7lDvE=` after two `nix build .#mattermost -L` invocations (so your nix-build -A should produce an identical result).

2. Use `nix-update -u mattermost` so it uses its update script (including the declared arguments)
