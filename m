From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/redmine: Can't send email via system-sendmail + Postfix due to hardening (since NixOS 24.11)
Date: Fri, 28 Feb 2025 00:19:14 +0000
Message-ID: <384998.c2689403114@nixpkgs.nixlore.dev>
In-Reply-To: <384998@nixpkgs.nixlore.dev>
References: <384998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384998#issuecomment-2689403114
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pvgoran Since the log messages complain about missing IPv6, could you please try this? Also, make sure to enable `NoNewPrivileges` again.

```
systemd.services.redmine.serviceConfig.RestrictAddressFamilies = lib.mkForce [
  "AF_UNIX"
  "AF_INET"
  "AF_INET6"
];
```
