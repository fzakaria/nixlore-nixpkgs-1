From: "skykanin" <skykanin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ani-cli: Allow configuring optionals via passthru.
Date: Wed, 18 Dec 2024 14:24:57 +0000
Message-ID: <302094.c2551455480@nixpkgs.nixlore.dev>
In-Reply-To: <302094@nixpkgs.nixlore.dev>
References: <302094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302094#issuecomment-2551455480
X-GitHub-Login: skykanin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure I like this added complexity which seems like a workaround for the fact that there is no concise way to override nix package configuration options from the nix3 CLI. The package declaration isn't the place to solve this and you can always do:
```
$ nix build -E '(__getFlake "nixpkgs").legacyPackages.${__currentSystem}.ani-cli.override { ... }' --impure
```
