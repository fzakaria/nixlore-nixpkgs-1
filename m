From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: Fix broken `-I` option
Date: Tue, 15 Oct 2024 21:39:27 +0000
Message-ID: <348886.c2415214476@nixpkgs.nixlore.dev>
In-Reply-To: <348886@nixpkgs.nixlore.dev>
References: <348886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348886#issuecomment-2415214476
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This improves the situation but doesn't quite resolve it. The `nixos-rebuild-target-host` nixos test has been failing for some time now, but it's the only one that seems to use `nixos-rebuild -I`. This PR allows it to progress to a certain point, but it still fails on the `-I` handling rather than where it's been failing for months now. Specifically:

```
deployer # error: invalid SSH host name '-I'
```
