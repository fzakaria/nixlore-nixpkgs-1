From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dunst: init module
Date: Mon, 10 Mar 2025 19:32:15 +0000
Message-ID: <387511.c2711624969@nixpkgs.nixlore.dev>
In-Reply-To: <387511@nixpkgs.nixlore.dev>
References: <387511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387511#issuecomment-2711624969
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> From what I could tell the functionality of reloading like done with the hm module doesn't work within nixpkgs. That is, systemd user services do not natively support restartTriggers and reloadTriggers. #246611

Apologies, I should've read the home manager code more in-depth. It doesn't use a restart trigger, but [kills dunst whenever the config changes](https://github.com/nix-community/home-manager/blob/12e26a74e5eb1a31e13daaa08858689e25ebd449/modules/services/dunst.nix#L202-L204). Do you think it could be run as a system service rather than a user service?
