From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replacing ofBorg with GitHub Actions
Date: Tue, 07 Jan 2025 18:13:04 +0000
Message-ID: <355847.c2575940071@nixpkgs.nixlore.dev>
In-Reply-To: <355847@nixpkgs.nixlore.dev>
References: <355847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355847#issuecomment-2575940071
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And the reason is that regular merges by GHA are not evaluated by CI, so there is no base job to compare against.

Hm. That's a problem. Depending on which commit is currently the latest on the target branch, you either get labelling and maintainer pings - or not. Entirely by chance, basically.

This needs to work in all cases.

I see some options here:
- do the periodic merges with an app token, which should allow triggering CI and thus eval?
- trigger eval via api after doing the periodic merge.
- run eval of the base branch as part of the PR, in the case that it was not evaluated, yet.
