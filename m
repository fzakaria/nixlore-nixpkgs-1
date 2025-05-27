From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42)
Date: Tue, 27 May 2025 17:10:55 +0000
Message-ID: <410912.c2913335529@nixpkgs.nixlore.dev>
In-Reply-To: <410912@nixpkgs.nixlore.dev>
References: <410912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410912#issuecomment-2913335529
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we can, sort of: doveconf would have to run on the machine that's actually running Dovecot, because the program will fail if e.g. the `dovenull` user doesn't exist

it would be nice if we could use a custom writer like for example Nginx does with `pkgs.writers.writeNginxConfig`, but `dovenull` isn't guaranteed to exist at eval time (which I think is when `writeNginxConfig` runs), so what would the next best thing be? a preStart? dovecot will fail to start if the config is wrong anyways...
