From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dovecot: improve and harden systemd unit
Date: Mon, 07 Jul 2025 14:51:31 +0000
Message-ID: <418722.c3045504895@nixpkgs.nixlore.dev>
In-Reply-To: <418722@nixpkgs.nixlore.dev>
References: <418722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418722#issuecomment-3045504895
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you retry with #422829? It relaxes `NoNewPriviliges`, which could resolve this.

Edit: for me the `auth-userdb` is 666 already.

```
srw-rw-rw-  1 dovecot2 root        0 Jul  6 03:22 auth-userdb
```

The issue comes from here https://github.com/dovecot/core/blob/d492236fa077cba1222695ca3267afb767235672/src/auth/auth-master-connection.c#L259-L263.
