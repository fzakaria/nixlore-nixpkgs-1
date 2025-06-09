From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidrome: create music folder with systemd.tmpfiles
Date: Mon, 09 Jun 2025 15:53:13 +0000
Message-ID: <385295.c2956203035@nixpkgs.nixlore.dev>
In-Reply-To: <385295@nixpkgs.nixlore.dev>
References: <385295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385295#issuecomment-2956203035
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[systemd-tmpfiles](https://www.freedesktop.org/software/systemd/man/latest/systemd-tmpfiles.html) is not attached to the navidrome unit. All it really does is create the folder if it doesn't exist and set permissions (only if that folder doesn't already exist).

Looking at the navidrome config it already has a bind config for the music dir: https://github.com/tebriel/nixpkgs/blob/2a574e25f14a9c2106f2844e92bb56d62127159c/nixos/modules/services/audio/navidrome.nix#L132
[BindReadOnlyPaths=](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#BindPaths=) should accomplish the thing you're using `ReadOnlyPaths` for. Are you setting `settings.MusicFolder`?
