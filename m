From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pnpm_{8,9,10}: add updateScript; pnpm_10: 10.6.3 -> 10.6.5
Date: Wed, 19 Mar 2025 12:28:43 +0000
Message-ID: <390687.rc2003212191@nixpkgs.nixlore.dev>
In-Reply-To: <390687.patch.69151f761be3@nixpkgs.nixlore.dev>
References: <390687@nixpkgs.nixlore.dev> <390687.patch.69151f761be3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390687#discussion_r2003212191
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pnpm/generic.nix b/pkgs/development/tools/pnpm/generic.nix
> @@ -75,6 +79,27 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> +        if [ "$latestTag" = "null" ]; then
> +          echo "No releases starting with v${majorVersion}"
> +          exit 0
> +        fi
> +
> +        latestVersion="''${latestTag#v}"
> +
> +        update-source-version ${finalAttrs.pname} "$latestVersion" --file=./pkgs/development/tools/pnpm/default.nix

```suggestion
        update-source-version pnpm_${majorVersion} "$latestVersion"
```
pname only matches now by accident. We really want to match the attr of the package which has no relation to pname. Also we don't need to specify file as that would break when moving the package to by-name.
