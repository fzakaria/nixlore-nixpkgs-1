From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden-cli: 2025.1.2 -> 2025.1.3
Date: Thu, 13 Feb 2025 19:43:04 +0000
Message-ID: <381564.rc1955116735@nixpkgs.nixlore.dev>
In-Reply-To: <381564.rc1954873065@nixpkgs.nixlore.dev>
References: <381564@nixpkgs.nixlore.dev> <381564.rc1954873065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381564#discussion_r1955116735
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-cli/package.nix b/pkgs/by-name/bi/bitwarden-cli/package.nix
> @@ -72,6 +69,13 @@ buildNpmPackage rec {
>      shopt -u globstar
>    '';
>  
> +  postInstall = ''
> +    # Remove the @bitwarden modules as they are broken (but unused) symlinks
> +    rm -rf $out/lib/node_modules/@bitwarden/clients/node_modules/@bitwarden

So, I looked into this a bit:
- The symlinks are a result of the npm **workspaces** feature. The workspaces are defined here: https://github.com/bitwarden/clients/blob/144f93895758b6c4eb453fe4c7312286a5dd1ee4/package.json#L33-L37
- As part of webpack bundling, everything in `node_modules` is marked as "external", so that it's not bundled into the `bw.js` file... **except** for everything from the `@bitwarden` namespace: https://github.com/bitwarden/clients/blob/144f93895758b6c4eb453fe4c7312286a5dd1ee4/apps/cli/webpack.config.js#L78-L83
- The node_modules folder in the output is created by copying it over in https://github.com/NixOS/nixpkgs/blob/848d5cf061270519802a8ed76a9d9727ce235d10/pkgs/build-support/node/build-npm-package/hooks/npm-install-hook.sh#L39

But of course, we're not copying all those `libs` and `apps` folder over for the other workspaces. That's fine, though, we don't need them - they have all been bundled already.

The npm-install-hook already tries to remove stuff from the node_modules folder before copying it by running `npm prune`. But of course, those symlinks can't be pruned away, they are not dev dependencies after all. Also.. it doesn't make sense for prune to do that, because it wouldn't save diskspace - the workspaces would still be there.

We can not remove those symlinks in the postConfigure hook - they **are needed at build time**.

The proper place to do that is `preInstall`, imho. Before stuff is copied over, we should already clean it up.

So this should work:

```nix
preInstall = ''
  rm -rf node_modules/{@bitwarden,.bin}
'';
```

It would be good to add a comment to at least say something about the workspaces and that they are bundled anyway or so.
