From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zoom-us: restore darwin support
Date: Sun, 04 May 2025 09:30:54 +0000
Message-ID: <403993.r2813407464@nixpkgs.nixlore.dev>
In-Reply-To: <403993@nixpkgs.nixlore.dev>
References: <403993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403993#pullrequestreview-2813407464
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Note: I know nothing about darwin, so this review is quite theoretical.  

Tested: `zoom-us.tests` still pass.  The update script still works (for all three system types).

For the record: This doesn't conflict with https://github.com/NixOS/nixpkgs/pull/403064 .  If both are merged, `zoom-us.tests` still pass, then including a new, small vm test.

Wouldn't it be easier to just revert [the top-most commit](https://github.com/NixOS/nixpkgs/pull/397036/commits/27f0cbcf5450774981adb4b7ef651678a9cc9d17) of [pull request that removed darwin support](https://github.com/NixOS/nixpkgs/pull/397036)?  [I intentionally placed that commit at the top of the branch there](https://github.com/NixOS/nixpkgs/pull/397036#issuecomment-2798876487), so that it can be reverted without conflicts in case darwin support needs to be restored.  On the other hand, if we want to clean up the build recipes, we should probably heed [the advice of @philiptaron](https://github.com/NixOS/nixpkgs/pull/397036#issuecomment-2848746298), given that the "unpacked" derivation has almost no common elements across the different platforms; we could split this up into two files (like `darwin.nix` and `linux.nix`, which are then selected by `package.nix`).
