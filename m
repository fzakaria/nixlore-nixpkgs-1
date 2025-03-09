From: "nyukuru" <nyukuru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dunst: init module
Date: Sun, 09 Mar 2025 21:41:49 +0000
Message-ID: <387511.c2709082347@nixpkgs.nixlore.dev>
In-Reply-To: <387511@nixpkgs.nixlore.dev>
References: <387511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387511#issuecomment-2709082347
X-GitHub-Login: nyukuru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FYI theres a [dunst home-manager module](https://home-manager-options.extranix.com/?query=dunst&release=master), here's a brief comparison to this PR:

I didn't think to check if hm had a module already so this was good insight

>  * this PR uses dunst as dbus package, while [hm creates a systemd service](https://github.com/nix-community/home-manager/blob/12e26a74e5eb1a31e13daaa08858689e25ebd449/modules/services/dunst.nix#L180-L196) and live config reloading works there

From what I could tell the functionality of reloading like done with the hm module doesn't work within nixpkgs. That is, systemd user services do not natively support restartTriggers and reloadTriggers. #246611
