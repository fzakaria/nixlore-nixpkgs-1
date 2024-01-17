From: "tcheneau" <tcheneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos.matrix-appservice-irc: systemd hardening breaks ExecStartPre script
Date: Wed, 17 Jan 2024 22:38:47 +0000
Message-ID: <273929.c1897206997@nixpkgs.nixlore.dev>
In-Reply-To: <273929@nixpkgs.nixlore.dev>
References: <273929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273929#issuecomment-1897206997
X-GitHub-Login: tcheneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @ntninja.

I applied the following workaround in the meantime (sharing it because the following syntax was a bit foreign to me before):
```nix
  systemd.services.matrix-appservice-irc.serviceConfig = {
      SystemCallFilter= [ "@system-service @pkey"
                          "~@privileged @resources"
                          "@chown" ];
  };
```
