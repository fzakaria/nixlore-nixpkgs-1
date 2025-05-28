From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] sourcehut.*: update
Date: Wed, 28 May 2025 01:55:57 +0000
Message-ID: <404203.c2914648175@nixpkgs.nixlore.dev>
In-Reply-To: <404203@nixpkgs.nixlore.dev>
References: <404203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404203#issuecomment-2914648175
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The last sourcehut version bump was more than a year ago, which is why the commits in this PR skip so many minor versions.

Upstream had some breaking changes since the meantime, notably:

- https://lists.sr.ht/~sircmpwn/sr.ht-admins/%3C9b26df48-b9be-4239-8b58-7c169228aa20@bitfehler.net%3E
- https://lists.sr.ht/~sircmpwn/sr.ht-admins/%3CD7A8MR95U2FR.FI91EX69XS7E@cmpwn.com%3E
- https://lists.sr.ht/~sircmpwn/sr.ht-admins/%3CD8GQ5O36682B.1W6TVU9M4XCAJ@ddevault.org%3E
- https://lists.sr.ht/~sircmpwn/sr.ht-admins/%3Cf3fd0c3f-d547-43fc-8ad9-5966b1708978@bitfehler.net%3E

When I merged this PR, I mistakingly expected all breaking changes were taking care off, which isn't the case. I am sorry for the issues that this has caused on your side.

> It unnecessarily changes the systemd service file names, which makes my additional changes to the service files go into the void

This is something I don't agree with, however. Support for overriding systemd units of modules is extremely limited. This isn't public API and there is no stability garuantee that such overrides will work indefinitely.

---

Anyhow, I am not quite sure how to proceed with this now.

Sourcehut wasn't building since 2 months prior to this PR and your other now-closed runtime issue from December 2024 (#360939) did not receive a response in all those months either. And now there is another new issue (#411553) caused by one of the upstream breaking changes that wasn't addressed.
Sourcehut is very much lacking maintenance beyond my fuckup of merging this PR. It lacks timely version bumps and it looks as if only one of the maintainers is semi-active. I do wonder if it would be better to simply drop Sourcehut entirely.

@marcin-serwin what prompted you to open this PR? Are you using Sourcehut yourself, or did you just come across this as part of Zero Hydra Failures?
@christoph-heiss, @nessdoor and @eadwu are you still using Sourcehut? Do you intend to maintain Sourcehut in the future?
