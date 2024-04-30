From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ssh: Make `~/.ssh/authorized_keys` optional in AuthorizedKeysFiles
Date: Tue, 30 Apr 2024 16:26:56 +0000
Message-ID: <279894.c2085874249@nixpkgs.nixlore.dev>
In-Reply-To: <279894@nixpkgs.nixlore.dev>
References: <279894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279894#issuecomment-2085874249
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mkg20001 pointed out the default could be made conditional on `stateVersion`, to significantly reduce the risk of breaking remote access on existing installs.

PS: Apparently not, for some reason the macOS builder ends up loading the `sshd` module, and it isn't supposed to require `stateVersion`.  How should we proceed there?
