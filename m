From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add nixos/ly module and package update
Date: Wed, 15 May 2024 20:46:49 +0000
Message-ID: <297434.c2113428950@nixpkgs.nixlore.dev>
In-Reply-To: <297434@nixpkgs.nixlore.dev>
References: <297434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297434#issuecomment-2113428950
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inspired by [this post](https://discourse.nixos.org/t/enable-plasma-6/40541/30) I took a look at [how the sddm module does it](https://github.com/NixOS/nixpkgs/blob/2057814051972fa1453ddfb0d98badbea9b83c06/nixos/modules/services/display-managers/sddm.nix#L298). They don't set `security.pam.services.ly.startSession`, so perhaps that's not necessary here either? I haven't tested removing it, but it may just resolve the issue.
Thinking about it, just adding `security.pam.services.ly.startSession = lib.mkForce false;` would be enough to test this theory. I hope to have some time tomorrow to test that.
