From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] desktoppr: init at 0.5
Date: Fri, 19 Sep 2025 10:40:45 +0000
Message-ID: <397284.rc2362497025@nixpkgs.nixlore.dev>
In-Reply-To: <397284@nixpkgs.nixlore.dev>
References: <397284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397284#discussion_r2362497025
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

Personally, I find trivial/one-line changes are usually simpler using `substituteInPlace --replace-fail` (typically run in `postPatch`).
```nix
postPatch = ''
  # Comment briefly explaining why this is needed
  substituteInPlace desktoppr/main.swift \
    --replace-fail '"0.5b"' '"0.5"'
'';
```
See https://nixos.org/manual/nixpkgs/unstable/#fun-substitute

As-per <https://github.com/NixOS/nixpkgs/pull/397284#discussion_r2362517573>: if there's a suitable commit somewhere, I'd prefer to fetch its patch instead of re-implementing it here in nixpkgs. Although, that's not _critical_ for such a trivial patch.

EDIT: as per your pr description, we should be able to fetch https://github.com/scriptingosx/desktoppr/commit/419363c28c99eb0f391bf231813af5e507c35573

Resolved
---

Also: Are we sure that including `b` in the version is incorrect? I assume upstream set this intentionally.

Is this patch only needed for `versionCheckHook`, or for other things too?

EDIT: Sorry, this is answered by https://github.com/scriptingosx/desktoppr/commit/419363c28c99eb0f391bf231813af5e507c35573 as linked in your PR description.
