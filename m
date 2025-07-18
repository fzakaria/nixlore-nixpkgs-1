From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] punes: migrate to by-name
Date: Fri, 18 Jul 2025 22:36:38 +0000
Message-ID: <425429.r3034942369@nixpkgs.nixlore.dev>
In-Reply-To: <425429@nixpkgs.nixlore.dev>
References: <425429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425429#pullrequestreview-3034942369
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please add `libsForQt5` and `qt6Packages` to the `punes` package, and `withQt6 ? false` as an option to change which of the sets is used for the build, and have `punes-qt6`'s `package.nix` just be:
```nix
{
  punes
}:
  
punes.override {
  withQt6 = true;
}
```

This makes it fit under the pre-`pkgs/by-name` package variant pattern [covered in the readme](https://github.com/NixOS/nixpkgs/blob/64f4c4f8a07663461ba66735cc4608e266c4de93/pkgs/by-name/README.md#manual-migration-guidelines), and avoids having the same software packaged twice, with updates that will get submitted individually by automation instead of together, just to cover a toolkit preference.
