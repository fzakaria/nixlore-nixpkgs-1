From: "Maxwell-lt" <Maxwell-lt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.woob
Date: Mon, 21 Apr 2025 21:43:39 +0000
Message-ID: <399969.c2819564338@nixpkgs.nixlore.dev>
In-Reply-To: <399969@nixpkgs.nixlore.dev>
References: <399969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399969#issuecomment-2819564338
X-GitHub-Login: Maxwell-lt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rolling back to the final 13.x `rich` version (13.9.4) would also satisfy the version constraint in `woob`, and I also don't think that 13.6.0 is actually meant to be marked as stable.

Looking deeper into the ReadTheDocs setup, it seems like 13.6.0 being marked as "stable" isn't actually intended. The ReadTheDocs build for stable has just been [failing for a while](https://github.com/Textualize/rich/issues/3575). See the [builds page](https://app.readthedocs.org/projects/rich/builds/), and notably the latest [build attempt for the stable docs](https://app.readthedocs.org/projects/rich/builds/27682791/), which is checking out Textualize/rich@72e3bb33d44fd96881f7742b77137983907a942f. It looks like 14.0.0 is actually considered "stable" by `rich`.

Rolling back `rich` seems like the best option to me as well to get these builds fixed quickly.

As a final note, it might not be too difficult to get the `woob` devs to update to 14, since the scope of the breaking changes in 14.0.0 are minor. Per the [release notes](https://github.com/Textualize/rich/releases/tag/v14.0.0), the breaking part is that an empty `NO_COLOR` or `FORCE_COLOR` environment variable is now treated as being disabled, which I would guess either will have no impact or a minor impact on `woob`.
