From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/orca: init, enable by default on Plasma
Date: Tue, 03 Sep 2024 13:54:27 +0000
Message-ID: <339069.c2326591439@nixpkgs.nixlore.dev>
In-Reply-To: <339069@nixpkgs.nixlore.dev>
References: <339069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339069#issuecomment-2326591439
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If this works on GNOME we should probably enable it by default there too.

GNOME currently adds this by default: https://github.com/NixOS/nixpkgs/blob/8b4061fd60ccc3b3f44b73faa7c983eacf7a6f7b/nixos/modules/services/x11/desktop-managers/gnome.nix#L368-L393

As does Cinnamon: https://github.com/NixOS/nixpkgs/blob/8b4061fd60ccc3b3f44b73faa7c983eacf7a6f7b/nixos/modules/services/x11/desktop-managers/cinnamon.nix#L173-L176

Though I don’t know if they turns on `speechd`. Perhaps we should migrate them to this option. @K900 would you prefer other people handle that?

Have we confirmed that it will actually read out the controls in the installer? If it does, then there’s some important gap between the Plasma and GNOME ISOs that is making Qt apps inaccessible in the former, and I don’t know enough Qt to guess what it might be.
