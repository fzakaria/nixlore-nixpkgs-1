From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bant: init at 0.1.5
Date: Wed, 19 Jun 2024 22:39:51 +0000
Message-ID: <314680.c2179535269@nixpkgs.nixlore.dev>
In-Reply-To: <314680@nixpkgs.nixlore.dev>
References: <314680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314680#issuecomment-2179535269
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New [**`bant`**](http://bant.build) [release](https://github.com/hzeller/bant/releases/tag/v0.1.5) came out in the meantime, changed to version 0.1.5

This can be made work with something @lromor has been working on: if the external bzlmod repository is bulit as fixed derivation, it can be passed to bazel with it not attempting to download the registry again after the build-phase:

https://github.com/lromor/nixpkgs/commit/ea780cab3a9393d2e15927c9903023fc86f99df4

Something like that would probably need to go into `build-bazel-package`, maybe with an override for the user to change the desired revision of the `bazel-central-registry` ? Leonardo, I think it would be good to create a pull request for nixpkgs changing the `build-bazel-package` and have the @NixOS/bazel maintainers review and help refine it.

(I could compile this PR when I patched in @lromor 's change to `build-bazel-package`)
