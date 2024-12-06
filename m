From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: /etc/nixos symlink no longer works on nixos-unstable-small
Date: Fri, 06 Dec 2024 11:38:19 +0000
Message-ID: <350036.c2522985039@nixpkgs.nixlore.dev>
In-Reply-To: <350036@nixpkgs.nixlore.dev>
References: <350036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350036#issuecomment-2522985039
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hitting a similar `error: path '/var/nixpkgs-channels/nixos' is a symlink` due to the symlink `/var/nixpkgs-channels/nixos -> nixos-24.11` which is used as `nix.nixPath = ["nixpkgs=/var/nixpkgs-channels/nixos" ...];`

In my case, setting `system.nixos.revision = "24.11";` seems to workaround the error.
