From: "sephii" <sephii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wagtail: relax django-taggit dependency
Date: Tue, 16 Jan 2024 10:00:03 +0000
Message-ID: <275356.c1893417317@nixpkgs.nixlore.dev>
In-Reply-To: <275356@nixpkgs.nixlore.dev>
References: <275356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275356#issuecomment-1893417317
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build works on this PR branch but is indeed broken on master because of https://github.com/NixOS/nixpkgs/pull/271586 . [The `willow` upgrade](https://github.com/NixOS/nixpkgs/pull/271586/commits/f970c06ca8106f9c2c006863f08a18ffc8c40a63) broke the `wagtail-localize` and `wagtail` packages. I’ve added a patch to relax the Willow dependency as well and rebased on master. The build should now pass.

Note the dependency [was fixed upstream](https://github.com/wagtail/wagtail/blob/0ec50f0d82aa0dec469871bb28343fff26e6c67d/setup.py#L33) on the main branch so this patch can be removed when the next Wagtail version will be released.
