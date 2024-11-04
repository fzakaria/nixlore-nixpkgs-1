From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: 0.19 -> 0.22
Date: Mon, 04 Nov 2024 21:50:49 +0000
Message-ID: <350069.c2455772972@nixpkgs.nixlore.dev>
In-Reply-To: <350069@nixpkgs.nixlore.dev>
References: <350069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350069#issuecomment-2455772972
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`

---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- nixos-install-tools

  :white_check_mark: 2 packages built:

- envision
- wivrn

Made some changes to the module:
Add options for server flags.
Refactor (it's a little easier to understand now).

I already tested it to confirm that it still functions the same:
- Application attribute is not set -> application not set in config and not added to path
- Application attribute is empty list -> application not set in config and not added to path
- Application is a package -> application set in config and added to service path
- Application is not a package -> asserts and notifies user
- Application list first element is package (no extra strings) -> application set in config and added to service path
- Application list first element is package (extra strings) -> application set in config with extra strings and added to service path
- Application list first element is not package -> asserts and notifies user
- Application is an attribute set -> asserts and notifies user
