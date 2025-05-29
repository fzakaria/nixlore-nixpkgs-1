From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42)
Date: Thu, 29 May 2025 17:37:04 +0000
Message-ID: <410912.c2920107352@nixpkgs.nixlore.dev>
In-Reply-To: <410912@nixpkgs.nixlore.dev>
References: <410912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410912#issuecomment-2920107352
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

quota is probably possible, but I'm totally unfamiliar with that plugin so haven't looked too much into it yet

SSL is more complicated, the options got renamed in 2.4 (see https://doc.dovecot.org/2.4.0/installation/upgrade/2.3-to-2.4.html#converted-settings)

if you want to do something like `mkRenamedOptionModule`, you need to know what to rename the option to and thus you need to evaluate `package.version`, which is - as far as I know - not possible since that creates a circular dependency -> infrec

fwiw, these are the options in question:

2.3:
`cfg.ssl_ca`, `cfg.ssl_cert`, `cfg.ssl_key`

2.4:
`cfg.settings.ssl_server_ca_file`, `cfg.settings.ssl_server_cert_file`, `cfg.settings.ssl_server_key_file`
