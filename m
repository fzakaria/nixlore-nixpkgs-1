From: "9ary" <9ary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ranger: 1.9.3-unstable-2023-08-23 -> 1.9.4, update script, tag in src, rm with lib
Date: Sun, 25 May 2025 22:37:54 +0000
Message-ID: <368588.c2908130145@nixpkgs.nixlore.dev>
In-Reply-To: <368588@nixpkgs.nixlore.dev>
References: <368588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368588#issuecomment-2908130145
X-GitHub-Login: 9ary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delayed response, but I've just received this change with 25.05.

This (hopefully unintentionally) undoes #280143, and is a breaking downgrade (ranger crashes on startup with my config because it's now missing sixel support, and I'm sure other things might be broken if other people were relying on the newer version previously packaged here).

1.9.4 was tagged off of the stable branch, which hadn't received any commits since 2019. There is only one meaningful commit in this release, while the previous pin is a snapshot of master, 720 commits ahead of 1.9.3:
- https://github.com/ranger/ranger/compare/v1.9.3...v1.9.4
- https://github.com/ranger/ranger/compare/v1.9.3...38bb8901004b75a407ffee4b9e176bc0a436cb15

The master branch is now over 800 commits ahead of stable as of this writing.

Considering @toonn (in their capacity as upstream) had [previously approved](https://github.com/NixOS/nixpkgs/pull/280143#pullrequestreview-1919587858) of packaging a snapshot of master here, I believe we should revert this downgrade (and preferably backport that to 25.05, as this is a regression from 24.11), then update unstable to the latest commit.
