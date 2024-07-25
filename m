From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling Geoclue2 should enable services.avahi
Date: Thu, 25 Jul 2024 07:15:12 +0000
Message-ID: <329522.c2249622510@nixpkgs.nixlore.dev>
In-Reply-To: <329522@nixpkgs.nixlore.dev>
References: <329522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329522#issuecomment-2249622510
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some steps that may help narrow the issue:

1. How are you testing that geoclue works? Through [redshift](http://jonls.dk/redshift/)? What does the demo-agent show, e.g. `/nix/store/fbs4f1xrx0bj3mggc0rqxx7p91z16ccm-geoclue-2.7.0/libexec/geoclue-2.0/demos/where-am-i` (the path to geoclue can be found with `ls /nix/store  | grep geoclue-2.7.0`, for example).

2. What is your intended [provider](https://man.archlinux.org/man/extra/geoclue/geoclue.5.en)? (e.g. nmea, wifi, static-source). Does it work if you set your location statically like https://github.com/NixOS/nixpkgs/issues/311595#issuecomment-2247989491?

3. What do `systemctl status geoclue.service`, `journalctl -u geoclue.service`,  `systemctl status --user geoclue-agent.service`, `journalctl --user-unit=geoclue-agent.service`, `systemctl status --user redshift.service`, and `journalctl --user-unit redshift.service` show? If `systemctl restart geoclue.service` fixes the issue (i.e. the issue only happens at boot), the boot log `journalctl -b` can also be useful.

4. Presumably redshift used to work and recently broke. Since the module hasn't been changed in months (https://github.com/NixOS/nixpkgs/commit/6afb255d976f85f3359e4929abd6f5149c323a02), what caused the change? did you upgrade recently? Otherwise, if your provider is wifi, I can think of https://github.com/NixOS/nixpkgs/issues/321121 as a possible culprit.
