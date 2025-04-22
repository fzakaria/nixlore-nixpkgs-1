From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Conflicting/confusing documentation regarding vendoring patches
Date: Tue, 22 Apr 2025 15:33:25 +0000
Message-ID: <400873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400873
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This arose during the review of #400155 

The nixpkgs contributing guide in the [Fetching patches](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#fetching-patches) section suggests using `fetchpatch` for "patches already merged upstream or published elsewhere". At the same time, the [Vendoring patches](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#vendoring-patches) section advises vendoring for patches "already proposed upstream but not merged yet". If we follow this logic then a patch is fine for fetching when it's in a fork but should be vendored once the fork author opens a PR upstream. This seems silly to me.

This rule also doesn't really seem to be respected: looking through nixpkgs there are many packages that fetch patches from open PRs, e.g.:

- https://github.com/mautrix/googlechat/pull/81 in `pkgs/by-name/ma/mautrix-googlechat/package.nix`
- https://github.com/Aeva/tangerine/pull/12/ in `pkgs/by-name/ta/tangerine/package.nix`
- https://github.com/jart/fabulous/pull/22 in `pkgs/development/python-modules/fabulous/default.nix`

Perhaps it's a good lint candidate to flag patches with URLs that contain `/pull/` as a substring or reference a repo different than the one in `src`. Related #387072.

cc @NixOS/documentation-team @awwpotato @LordGrimmauld

---
GitHub: https://github.com/NixOS/nixpkgs/issues/400873
