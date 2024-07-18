From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf: remove with-app-basename flag that exposes LibreWolf in the user agent string when resistFingerprinting is disabled
Date: Thu, 18 Jul 2024 15:34:04 +0000
Message-ID: <321083.r2186207175@nixpkgs.nixlore.dev>
In-Reply-To: <321083@nixpkgs.nixlore.dev>
References: <321083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321083#pullrequestreview-2186207175
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This is the mozconfig that upstream actually uses to build: https://codeberg.org/librewolf/source/src/branch/main/assets/mozconfig.new. The app-basename option is not present there. So I agree that the app-basename option should not be present in the Nix build.

- Tested a build without the app-basename flag on NixOS x86_64-linux
- Verified that setting app-basename produces the undesirable User-Agent behavior when resistFingerprinting is off
- Verified that removing app-basename fixes the undesirable User-Agent behavior when resistFingerprinting is off

The gentoo build has the same problem: https://codeberg.org/librewolf/gentoo/src/commit/c3d6a2e1eb59f5651b54782ef259b47b8b2c4847/www-client/librewolf/librewolf-128.0_p2.ebuild#L835

The arch build does not have the problem: https://codeberg.org/librewolf/arch/src/commit/88e990dbefccb277b40cd722962adcd92baca447/PKGBUILD#L129

Related:
- https://codeberg.org/librewolf/issues/issues/1896
- https://old.reddit.com/r/LibreWolf/comments/151q1mx/disabling_resistfingerprinting_breaks_audio_for/ (gentoo)

Thanks for the contribution and sorry for the review delay.

Reviewed-by: squalus <squalus@users.noreply.github.com>
