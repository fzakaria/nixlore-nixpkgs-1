From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sioyek: 2.0.0 -> 2.0.0-unstable-2024-09-29
Date: Sat, 05 Oct 2024 23:22:26 +0000
Message-ID: <283813.c2395224364@nixpkgs.nixlore.dev>
In-Reply-To: <283813@nixpkgs.nixlore.dev>
References: <283813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283813#issuecomment-2395224364
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xyven1 it seems you might need to add `passthru.updateScript` and `nix-update-script` as an input? See, e.g.

https://github.com/NixOS/nixpkgs/blob/bc947f541ae55e999ffdb4013441347d83b00feb/pkgs/by-name/me/merge-ut-dictionaries/package.nix#L1-L5

https://github.com/NixOS/nixpkgs/blob/bc947f541ae55e999ffdb4013441347d83b00feb/pkgs/by-name/me/merge-ut-dictionaries/package.nix#L73-L78

and the [contributing README](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#automatic-package-updates). This seems to correctly generate PRs like https://github.com/NixOS/nixpkgs/pull/343670.

Reading the [nix-update](https://github.com/Mic92/nix-update?tab=readme-ov-file#usage) README I think the code for sioyek should be should be

```nix
passthru.updateScript = nix-update-script {
  extraArgs = [
    "--version"
    "branch=development"
  ];
};
```

If you could add this and also me as a maintainer, I'll post on the discourse, thanks!
