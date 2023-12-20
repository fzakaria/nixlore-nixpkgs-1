From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update package.nix
Date: Wed, 20 Dec 2023 20:12:40 +0000
Message-ID: <275672.c1865071426@nixpkgs.nixlore.dev>
In-Reply-To: <275672@nixpkgs.nixlore.dev>
References: <275672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275672#issuecomment-1865071426
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should take a look at https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md, but here are a number of issues with this PR:
- You've updated the version but not the hash of the source. If it compiles this means it is probably building the old version of the software, otherwise it will fail to build since the hash doesn't match the new appimage.
- It is targeted directly at the `nixos-23.11` branch, it should be targeted at either `master` or `release-23.11` depending on whether it only applies to the stable branch.
- commit message should mention the changed package.
