From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_python3Packages.setuptoolsBuildHook:_deprecate_?= =?utf-8?q?=F0=9F=91=8B?=
Date: Sat, 10 May 2025 14:49:53 +0000
Message-ID: <405745.c2868941865@nixpkgs.nixlore.dev>
In-Reply-To: <405745@nixpkgs.nixlore.dev>
References: <405745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405745#issuecomment-2868941865
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We have no mechanism to nudge people

Actually, we do. I think that mechanism is `nixpkgs-vet` and its [ratchet checks](https://github.com/NixOS/nixpkgs-vet?tab=readme-ov-file#ratchet-checks). Implementing a check there could at least prevent new uses showing up.

Maybe the concept of those checks could be applied slightly wider: Currently they just confirm that (a) already confirming files continue to do so and (b) new files will confirm with the rules. We could also invent a category of checks that would fail when the related file is touched, no matter whether it failed or passed before.

This way it would be possible to force users who touch a package, e.g. for update, to also clean it up at the same time. If they don't do it, CI would fail.

Edit / posted at the same time:

> I believe we need a deprecation notice targeted at nixpkgs developers rather than warnings for nix users.

Yes - that's exactly what CI is in general. So we must make CI fail for those cases. Just in a way that doesn't fail CI for everyone, just because *some* package is still using setuptools.
