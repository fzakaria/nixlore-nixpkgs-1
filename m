From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mumble: crash on launch (missing paths/libs?)
Date: Tue, 25 Mar 2025 19:23:14 +0000
Message-ID: <392992.c2752303618@nixpkgs.nixlore.dev>
In-Reply-To: <392992@nixpkgs.nixlore.dev>
References: <392992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392992#issuecomment-2752303618
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@felixsinger](https://github.com/felixsinger) best course of action to do that? Pull in an old Nipkgs pin for Mumble … or overlay on old Poco?

You are using the unstable channel? Then I would clone nixpkgs, checkout `nixos-unstable` and revert the related commits from that pull request. Then either build a new derivation with `nixos-rebuild switch -I nixpkgs=<path_to_your_repo>` or just build Mumble within the repository with `nix-build -A mumble`.
