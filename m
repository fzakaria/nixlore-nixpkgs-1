From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add nixos/ly module and package update
Date: Wed, 15 May 2024 19:37:42 +0000
Message-ID: <297434.c2113323877@nixpkgs.nixlore.dev>
In-Reply-To: <297434@nixpkgs.nixlore.dev>
References: <297434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297434#issuecomment-2113323877
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I found out about this problem is that home-manager creates [a systemd user target](https://github.com/nix-community/home-manager/blob/44677a1c96810a8e8c4ffaeaad10c842402647c1/modules/services/window-managers/hyprland.nix#L249) which is bound to `graphical-session.target` and is started immediately at pam login due to this module setting `security.pam.services.ly.startSession = true;`. So that happens before Hyprland is started, which causes these issues.
I don't know how to solve it in a clean way though.
