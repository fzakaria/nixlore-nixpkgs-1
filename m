From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/radicle: fix support of absolute file paths for SSH keys
Date: Fri, 26 Jul 2024 23:36:26 +0000
Message-ID: <329731.c2253648560@nixpkgs.nixlore.dev>
In-Reply-To: <329731@nixpkgs.nixlore.dev>
References: <329731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329731#issuecomment-2253648560
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, I should not have dropped the `str` type for `privateKeyFile`:
> - [X] Only support absolute paths for privateKeyFile by dropping str type.

`str` is actually needed to use an encrypted `privateKeyFile`, as in:

```console
$ ssh-keygen -t ed25519 -f radicle -N ""
$ systemd-creds encrypt --name radicle --with-key=auto radicle radicle.cred
```
And:
```nix
services.radicle.privateKeyFile = "radicle:${path/to/radicle.cred}"
```
Here the name of the credential appears as a prefix and thus `privateKeyFile` is no longer a `path`.
