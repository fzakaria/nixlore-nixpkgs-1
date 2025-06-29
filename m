From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gitea: drop mailerUseSendmail option and use PROTOCOL as an indication instead
Date: Sun, 29 Jun 2025 17:01:34 +0000
Message-ID: <384582.c3016864996@nixpkgs.nixlore.dev>
In-Reply-To: <384582@nixpkgs.nixlore.dev>
References: <384582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384582#issuecomment-3016864996
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks my config: https://github.com/qbit/xin/blob/main/hosts/box/default.nix#L675-L695

```
error: A definition for option `services.gitea.settings.mailer.SENDMAIL_PATH'\'' is not of type `absolute path'\''. Definition values:
- In `/nix/store/7rbnmr95zp5b7nha1wydrg4rkkn3a5fd-source/nixos/modules/services/misc/gitea.nix'\'': "sendmail"
```

Seems that the absolute path check needs to be removed?
