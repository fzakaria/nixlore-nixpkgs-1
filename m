From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/getty: only include if `config.console.enable == true`
Date: Fri, 16 Jan 2026 12:41:52 +0000
Message-ID: <363533.c3759859888@nixpkgs.nixlore.dev>
In-Reply-To: <363533@nixpkgs.nixlore.dev>
References: <363533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363533#issuecomment-3759859888
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm yeh you're right; I think my gripe is with the getty module being conditional on console being true.

Lets not revert this.  We just need to have a fix on top I Think.

Though idk if we need a dedicated `getty.enable` option. The way to disable getty setup is to not have a `console` kernel param and no `tty.*` related kernel params; a dedicated `enable` option seems to be not needed.
Systemd already takes care of the rest. There is no need for any of this logic to be in NixOS
