From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dovecot: remove hard coding path to module dir
Date: Mon, 10 Mar 2025 16:08:45 +0000
Message-ID: <387642.r2671524363@nixpkgs.nixlore.dev>
In-Reply-To: <387642@nixpkgs.nixlore.dev>
References: <387642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387642#pullrequestreview-2671524363
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested again, again after after cherry-picking the commit onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/36fd87baa9083f34f7f5027900b62ee6d09b1f2f):

*   With proper configuration file, `dovecot` starts and handles POP3- and IMAP-connections, without the need to create `/etc/dovecot` or other files in privileged directories.
*   The test derivations `dovecot.tests nixosTests.{alps,dovecot,gitlab,opensmtpd,opensmtpd-rspamd,parsedmarc,rss2email}` build/pass successfully.

It feels a bit awkward to hardcode a path like `/run/current-system/sw/lib/dovecot/modules/settings` in the binary, but I don't understand the dovecot module system good enough to approve or oppose that design.
