From: "DivineGod" <DivineGod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: localectl fails to find console keyboard definitions
Date: Mon, 31 Mar 2025 00:46:45 +0000
Message-ID: <286283.c2764851509@nixpkgs.nixlore.dev>
In-Reply-To: <286283@nixpkgs.nixlore.dev>
References: <286283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286283#issuecomment-2764851509
X-GitHub-Login: DivineGod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to find a way to run the command with an environment variable to allow the command to search the right directories.

`SYSTEMD_KEYMAP_DIRECTORIES=$(nix eval --raw 'nixpkgs#kbd')/share/keymaps localectl list-keymaps`
