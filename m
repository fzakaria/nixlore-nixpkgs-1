From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dovecot: improve and harden systemd unit
Date: Mon, 07 Jul 2025 12:58:22 +0000
Message-ID: <418722.c3044970267@nixpkgs.nixlore.dev>
In-Reply-To: <418722@nixpkgs.nixlore.dev>
References: <418722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418722#issuecomment-3044970267
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also broke my dovecot in a different way. postfix was receiving the mail but couldn't flush it to dovecot.
```
lmtp(2046879): Connect from local
auth: Error: client doesn't have lookup permissions for this user: userdb uid (1000) doesn't match peer uid (990) (to bypass this check, set: service auth { unix_listener /run/dovecot2/auth-userdb { mode=0777 } })
lmtp(kevincox@s2.kcox.ca)<2046879><+2cjMaDCa2ifOx8AuWT1EA>: Error: auth-master: userdb lookup(kevincox@s2.kcox.ca): Auth USER lookup failed
lmtp(2046879): Error: lmtp-server: conn unix:pid=2046873,uid=13 [1]: rcpt kevincox@s2.kcox.ca: Failed to lookup user kevincox@s2.kcox.ca: Internal error occurred. Refer to server log for more information.
lmtp(2046879): Disconnect from local: Logged out (state=READY)
```
So maybe for PAM auth this needs to be updated as well?
