From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dovecot: do not run auth service under root
Date: Tue, 30 Jan 2024 08:35:12 +0000
Message-ID: <284816.r1850511855@nixpkgs.nixlore.dev>
In-Reply-To: <284816@nixpkgs.nixlore.dev>
References: <284816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284816#pullrequestreview-1850511855
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'm getting `IMAP command 'LOGIN <user> <pass>' returned an error: NO [UNAVAILABLE] Temporary authentication failure. [<hostname>:2024-01-30 08:34:09]` with this patch applied.

The serverside error is: `auth: Error: passwd-file(<email address>,<ip address>,<some secret>): open(/run/dovecot2/passwd) failed: Permission denied (euid=46(dovecot2) egid=46(dovecot2) missing +r perm: /run/dovecot2/passwd, dir owned by 0:0 mode=0755)`
