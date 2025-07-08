From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Add CPE fields to meta
Date: Tue, 08 Jul 2025 14:16:10 +0000
Message-ID: <409797.c3049153262@nixpkgs.nixlore.dev>
In-Reply-To: <409797@nixpkgs.nixlore.dev>
References: <409797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409797#issuecomment-3049153262
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Let's flatten the discussion here since the one remaining issue is list vs no-list.

> Could it be that we have two pieces of software in one derivation so that we need two identifiers for them? I think that could happen, so making it a list is just future proof even if it is only used by 5 packages and not even by default.

Yes, we could and we do have multiple pieces of software in one package (there was an example of any package with Electron). I feel like we could add support for this case later. We have a provision for versioning these, so I would rather avoid overcomplicating API from the start, and try to cover most general cases first.

Note that there's two places where we might need lists here: one described by you (multiple pieces of software in one package), one described by @h0nIg (multiple possible CPEs for one piece of software).

> Wouldn't this require us to modify every package and confirm that every guess is correct?

Yes, it would. As it is, adding CPE to a package won't happen automatically, because we cannot guess the value of `vendor` field. It means that for each package one would need to check how it appears in NIST CPE dictionary or NVD. I argue that this would be the perfect time to also make sure the version fields is covered, but I'm OK with someone coming in, guessing `vendor` and leaving `version` and `update` to be guessed by the machine.
