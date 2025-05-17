From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: no systemd-journald-audit on containers
Date: Sat, 17 May 2025 14:51:31 +0000
Message-ID: <407996.c2888438580@nixpkgs.nixlore.dev>
In-Reply-To: <407996@nixpkgs.nixlore.dev>
References: <407996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407996#issuecomment-2888438580
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As linked in the other PR (I updated the comment now) I want to *always* include the *full* unit.

The contents will be: https://github.com/systemd/systemd/blob/main/units/systemd-journald-audit.socket

Which already has a 

```
ConditionSecurity=audit
ConditionCapability=CAP_AUDIT_READ
```

which means it will already automatically be skipped in containers

I just want to unconditionally include `systemd-journald-socket.audit`
