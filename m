From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Test `pkgs/by-name` ratchet check and remove unneeded definition in `all-packages.nix`
Date: Thu, 21 Dec 2023 23:34:15 +0000
Message-ID: <275916.c1867051917@nixpkgs.nixlore.dev>
In-Reply-To: <275916@nixpkgs.nixlore.dev>
References: <275916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275916#issuecomment-1867051917
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm the ratchet check works, see [logs](https://github.com/NixOS/nixpkgs/actions/runs/7294254776/job/19878784939?pr=275916):

```
pkgs.vcpkg-tool: This attribute is manually defined (most likely in pkgs/top-level/all-packages.nix), which is only allowed if the definition is of the form `pkgs.callPackage pkgs/by-name/vc/vcpkg-tool/package.nix { ... }` with a non-empty second argument.
Validation failed, see above errors
To run locally: ./maintainers/scripts/check-by-name.sh master https://github.com/NixOS/nixpkgs.git
```

Note how even though in that commit there were _two_ such manual definitions with an empty attribute set, it didn't complain about the one that was already in the base branch.

And a local run:
```
❯ ./maintainers/scripts/check-by-name.sh master https://github.com/NixOS/nixpkgs.git
Using HEAD commit fa0f99f6c3c9205b22415903969f9a90cce79bac
Creating Git worktree for the HEAD commit in /tmp/tmp.cmU8LizOzO/merged.. Done
Fetching base branch master to compare against.. 02b3c06b1ce6b2fb2af10d99e5c2e99a7cc6bf94
Creating Git worktree for the base branch in /tmp/tmp.cmU8LizOzO/base.. Done
Merging base branch into the HEAD commit in /tmp/tmp.cmU8LizOzO/merged.. fa0f99f6c3c9205b22415903969f9a90cce79bac
Determining the channel to use for PR base branch master.. nixos-unstable
Fetching latest version of channel nixos-unstable.. /nix/store/wsvg18n13c9b39fxill149kh2zb0yhks-source
Git revision of channel nixos-unstable is 54aac082a4d9bb5bbc5c4e899603abfb76a3f6d6
Fetching the prebuilt version of nixpkgs-check-by-name.. /nix/store/381kv4kh7sx2a43w8vcbqcy67msvyfzq-nixpkgs-check-by-name
Running nixpkgs-check-by-name..
pkgs.vcpkg-tool: This attribute is manually defined (most likely in pkgs/top-level/all-packages.nix), which is only allowed if the definition is of the form `pkgs.callPackage pkgs/by-name/vc/vcpkg-tool/package.nix { ... }` with a non-empty second argument.
Validation failed, see above errors
Cleaning up.. Done
```
