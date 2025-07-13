From: "norpol" <norpol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Netdata make package upstream aligned
Date: Sun, 13 Jul 2025 07:48:17 +0000
Message-ID: <424414.c3066698578@nixpkgs.nixlore.dev>
In-Reply-To: <424414@nixpkgs.nixlore.dev>
References: <424414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424414#issuecomment-3066698578
X-GitHub-Login: norpol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks good but I don't understand the problem with the wait, doesn't systemd timeout the wait if netdata didn't come up?

The ExecStartPost isn't necessary meant for this use case, it will fall eventually but actually will take much longer than necessary when it fails during startup. It hides error messages and it isn't really needed since in particular with netdata there shouldn't be any program that depends on readiness of it.
