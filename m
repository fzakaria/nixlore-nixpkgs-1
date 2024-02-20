From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users-groups: warn on ambiguous password settings
Date: Tue, 20 Feb 2024 11:00:58 +0000
Message-ID: <287506.c1953967850@nixpkgs.nixlore.dev>
In-Reply-To: <287506@nixpkgs.nixlore.dev>
References: <287506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287506#issuecomment-1953967850
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> unfortunately a different one from the nix-community impermanence module most are using, so i can't share an easily reproducible config

I asked specifically for impermanence because it's not possible to persist /etc/shadow & /etc/passwd there. IIRC the impermanence script would need to run before the users-groups activation script, but that's not possible for reasons I forgot.

Do you have a similar issue? Because if you actually can save your `/etc/shadow` & `/etc/passwd` across reboots, then I wouldn't expect you to run into this issue at all: users-groups doesn't seem to touch the password field in shadow if it can't read from the file as demonstrated above, so the old one is kept.
