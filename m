From: "no-mood" <no-mood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/gnome-keyring: add SSH support by exporting SSH_AUTH_SOCK
Date: Fri, 24 May 2024 13:12:46 +0000
Message-ID: <310978.c2129505664@nixpkgs.nixlore.dev>
In-Reply-To: <310978@nixpkgs.nixlore.dev>
References: <310978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310978#issuecomment-2129505664
X-GitHub-Login: no-mood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before making a commit, the idea would be to add a level of abstraction and create an additional option that sets `$SSH_AUTH_SOCK`. Each module will then offer an option to be set as SSH Agent using that option.

Example: The new option will be `users.users.<name>.SSHAgent`. Each module, like Gnome-Keyring, instead of setting `SSH_AUTH_SOCK` directly, will access the SSHAgent parameter like this:
`users.users.<name>.SSHAgent ="$XDG_RUNTIME_DIR/ssh-agent"`.

By creating this option, checking for other active SSH agents won't be needed.
