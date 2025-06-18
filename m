From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: fix plugins.addPlugins
Date: Wed, 18 Jun 2025 11:55:36 +0000
Message-ID: <417186.c2983893896@nixpkgs.nixlore.dev>
In-Reply-To: <417186@nixpkgs.nixlore.dev>
References: <417186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417186#issuecomment-2983893896
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using this fix early is a pain without https://github.com/NixOS/nix/issues/3920 or https://github.com/jfly/flake-input-patcher, because AFAICT an overlay for `addPlugins` would need to entirely re-implement it. This is because `addPlugins` isn't overridable.[^1] 

Therefore it'd be nice to get this reviewed and merged by the jetbrains guys fairly quickly, so that a fix can propagate to the unstable channels.

EDIT: in hindsight, the package _returned by_ `addPlugins` is overridable, so you could apply this fix early with something like:
```nix
(plugins.addPlugins idea-community-src [ "ideavim" ]).overrideAttrs {
  # TODO ...
}
```

---

I've pushed a merge commit to my fork (84ebf32bd49656559c93dc424c3bea9eb85f0445) that merges this PR onto the most recent `nixos-unstable` (9e83b64f727c88a7711a2c463a7b16eedb69a84c). This allows more easily testing locally and/or using the PR early to fix a broken system without needing to remove all usage of `addPlugins`.

My config's update PR ~~is building~~ _was built_ here: [MattSturgeon/nix-config/actions/runs/15732043932](https://github.com/MattSturgeon/nix-config/actions/runs/15732043932?pr=62)

If you're using flakes, you can use it yourself by overriding your flake input using `nix flake lock`.

```sh
nix flake lock --commit-lock-file \
  --override-input nixpkgs 'github:NixOS/nixpkgs/84ebf32bd49656559c93dc424c3bea9eb85f0445'
```

If you'd rather not use my merge commit, github also automatically creates a merge commit targeting the base branch (`master`) whenever a PR is updated. This is at the `refs/pull/417186/merge` ref.

```sh
nix flake lock --commit-lock-file \
  --override-input nixpkgs 'github:NixOS/nixpkgs?ref=pull/417186/merge'
```

[^1]: `callPackage` can make functions overridable by turning them into functors ([noogle](https://noogle.dev/md/tutorials/functors), [nix manual](https://nix.dev/manual/nix/2.28/language/syntax#attrs-literal))
