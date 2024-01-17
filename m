From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: use epoch for layers and mtime
Date: Wed, 17 Jan 2024 13:43:23 +0000
Message-ID: <281443.r1827302577@nixpkgs.nixlore.dev>
In-Reply-To: <281443@nixpkgs.nixlore.dev>
References: <281443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281443#pullrequestreview-1827302577
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like a good idea.
TODO:
- document this behavior in the manual
- add a release note in the breaking changes section
   - web servers and perhaps other services can be sensitive to mtime
      - e.g. when serving a store path, make sure your responses do not have a `Last-Modified` header
- test in `nixos/tests/docker-tools.nix`
- explain why the customization layer mtime is still impure, and/or fix that too (and => when it's configurable)
