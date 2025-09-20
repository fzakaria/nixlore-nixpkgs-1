From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] desktoppr: init at 0.5
Date: Sat, 20 Sep 2025 12:11:25 +0000
Message-ID: <397284.rc2365608874@nixpkgs.nixlore.dev>
In-Reply-To: <397284.rc2362497025@nixpkgs.nixlore.dev>
References: <397284@nixpkgs.nixlore.dev> <397284.rc2362497025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397284#discussion_r2365608874
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/desktoppr/0001-updated-version-in-code-as-well.patch b/pkgs/by-name/de/desktoppr/0001-updated-version-in-code-as-well.patch
> @@ -0,0 +1,25 @@
> [...]
> +--- a/desktoppr/main.swift
> ++++ b/desktoppr/main.swift
> +@@ -22,7 +22,7 @@ import Foundation
> + import AppKit
> + import CryptoKit
> +
> +-let version = "0.5b"
> ++let version = "0.5"

> I removed the Xcode version bump since [...] it was causing a merge conflict when I cherry picked it onto the v0.5 tag.

In this case we could use fetchpatch with its [`includes` or `excludes` arguments](https://github.com/NixOS/nixpkgs/blob/a0959a7457327eb5a98c222d5962ff95c6a3fe3e/pkgs/build-support/fetchpatch/default.nix#L18-L19). When used, the patch is filtered using [`filterdiff`](https://www.mankier.com/1/filterdiff)'s `--include` or `--exclude` respectively.

```nix
(fetchpatch {
  url = "https://github.com/scriptingosx/desktoppr/commit/419363c.patch";
  includes = [
    "desktoppr/main.swift"
  ];
})
```

(This would be my preference, but it's not blocking. The `substitute` patch is so trivial that it doesn't really matter which approach we take here. Either method will only last until the next version bump anyway.)
