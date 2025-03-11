From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dovecot: remove hard coding path to module dir
Date: Tue, 11 Mar 2025 20:15:17 +0000
Message-ID: <387642.c2715605999@nixpkgs.nixlore.dev>
In-Reply-To: <387642@nixpkgs.nixlore.dev>
References: <387642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387642#issuecomment-2715605999
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the explanation! So the additional modules are always loaded from `/run/current-system/sw/lib/dovecot/modules/settings` now right?

Yes, and from `/run/current-system/sw/lib/dovecot/modules`.

Example. The sieve module is loaded from here `/run/current-system/sw/lib/dovecot/modules/settings/libmanagesieve_settings.so`. Then it looks for the `imap_sieve` extension at the path specified in the `mail_plugin_dir` parameter.
