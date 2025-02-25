From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/redmine: Can't send email via system-sendmail + Postfix due to hardening (since NixOS 24.11)
Date: Tue, 25 Feb 2025 12:29:43 +0000
Message-ID: <384998.c2681805484@nixpkgs.nixlore.dev>
In-Reply-To: <384998@nixpkgs.nixlore.dev>
References: <384998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384998#issuecomment-2681805484
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Email sending worked before NixOS 24.11. It was broken by commit 0f599d1e68793860adcce05419ff778f1c5b0987. I was able to restore the functionality by tuning the systemd service configuration like this:

```
systemd.services.redmine.serviceConfig.NoNewPrivileges = lib.mkForce false;
systemd.services.redmine.serviceConfig.RestrictAddressFamilies = lib.mkForce [];
```

Commit 1631e6056ef5e3ef187aa4b90b4679c79ea47dad added more hardening options, but it isn't included in NixOS 24.11. I didn't check if my systemd service configuration modifications still allow sendmail to to be used by Redmine after this commit.
