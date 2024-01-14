From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-rebuild: fix issues when using `--target-host`
Date: Sun, 14 Jan 2024 01:34:38 +0000
Message-ID: <277642.c1890816780@nixpkgs.nixlore.dev>
In-Reply-To: <277642@nixpkgs.nixlore.dev>
References: <277642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277642#issuecomment-1890816780
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found an even worse problem as well, which was already caught by the tests, but not reported well by ofborg. I did check the list, but missed the single grey status this time.

Fixes available in https://github.com/NixOS/nixpkgs/pull/280842; will merge as soon as tests pass locally.

If any other issues come up, consider reverting both PRs unless trivially fixable.

TODO:
- [ ] Add regression test for `--build-host`. I suggest extending the target host test for this; seems more efficient that way. Maybe rename it to `-remote-hosts`? Keep the existing test case in the testScript as is.
