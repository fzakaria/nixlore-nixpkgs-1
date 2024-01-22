From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Dovecot: Do not include empty sieve_extensions and sieve_global_extensions
Date: Mon, 22 Jan 2024 18:02:47 +0000
Message-ID: <281915.c1904530840@nixpkgs.nixlore.dev>
In-Reply-To: <281915@nixpkgs.nixlore.dev>
References: <281915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281915#issuecomment-1904530840
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke dovecot for me:
```
doveconf: Fatal: Error in configuration file /etc/dovecot/dovecot.conf line 75: Section not allowed here
```
because `/etc/dovecot/dovecot.conf` contains these lines:
```
plugin {
  sieve_plugins = 
sieve_extensions = +fileinto}
#Extra Config


service imap-login {
```
and my configuration uses [Simple NixOS mailserver](https://gitlab.com/simple-nixos-mailserver/nixos-mailserver) but also contains
```nix
services.dovecot2.sieve.extensions = [ "fileinto" ];
```
