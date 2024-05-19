From: "no-mood" <no-mood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/gnome-keyring: add SSH support by exporting SSH_AUTH_SOCK
Date: Sun, 19 May 2024 14:13:04 +0000
Message-ID: <310978.c2119252826@nixpkgs.nixlore.dev>
In-Reply-To: <310978@nixpkgs.nixlore.dev>
References: <310978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310978#issuecomment-2119252826
X-GitHub-Login: no-mood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is another problem. SSH_AUTH_SOCK should be mutually exclusive in various modules to avoid undefined behavior. In the current implementation, they will not conflict with each other during eval.

Something like this was added here: https://github.com/NixOS/nixpkgs/blob/71bae31b7dbc335528ca7e96f479ec93462323ff/nixos/modules/programs/gnupg.nix#L238-L242
I feel like we could use add another layer and make an option. Something like `services.keyring = gnome-keyring`
