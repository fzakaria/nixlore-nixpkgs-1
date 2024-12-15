From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-component-tests: Remove top level attribute
Date: Sun, 15 Dec 2024 22:42:47 +0000
Message-ID: <364068.c2544146771@nixpkgs.nixlore.dev>
In-Reply-To: <364068@nixpkgs.nixlore.dev>
References: <364068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364068#issuecomment-2544146771
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We created this workaround because people started complaining that building home-assistant in their nixpkgs-review was too expensive and so currently only the rebuild count for home-assistant's non-optional dependencies will be inflated by all its test runs.

If we folded all tests back into home-assistant itself, then we'd be fixing the rebuild count but at the same time regressing the review experience for lots more pull requests than just uv.

Additionally, we'd lose the ability to granularly bisect component breakages.

I agree what we have right now is a hack, but the status quo really has the smallest impact on everyone involved.
